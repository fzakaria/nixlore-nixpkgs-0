From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Sun, 12 Apr 2026 23:10:37 +0000
Message-ID: <507728.c4232946013@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4232946013
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some reverse engineering on the `updater_bootstrap` binary to confirm there really isn't a way to make it download a specific version, figured I'd document it properly in case anyone else goes down this rabbit hole

## tl;dr

**there is no way to make the `updater_bootstrap` CLI download a specific version.** the binary always hits `/manifests/latest` which always returns the newest version. no CLI flags, no env vars, no config files, no sqlite pre-seeding - nothing. `pinned_update` in the db schema is just internal state tracking for resuming interrupted installs

bootstrapping ourselves (fetching directly from the CDN) is the only viable path here

## reverse engineering methodology

grabbed the tarball, extracted the binary, ran it through ghidra headless (ghidra auto-applied `rust-common` data types which helped a lot), then cross-referenced the decompiled output with raw string analysis

### setup (reproducible with nix-shell)
```bash
# download the tarball
mkdir -p ~/discord-re && cd ~/discord-re
curl -sL -o discord-dev.tar.gz \
  "https://development.dl2.discordapp.net/apps/linux/0.0.239/discord-development-0.0.239.tar.gz"
tar xzf discord-dev.tar.gz

# verify we have the right thing
file DiscordDevelopment/updater_bootstrap
# ELF 64-bit LSB pie executable, x86-64, stripped

# quick string analysis
nix-shell -p binutils --run \
  'strings DiscordDevelopment/updater_bootstrap | grep -iE "(manifest|version|update|channel|pinned|install|query)" | sort -u'
```
### ghidra headless analysis
```bash
mkdir -p ~/discord-re/ghidra_project ~/discord-re/ghidra_scripts

# step 1: import + auto-analysis (ghidra applies rust-common types automatically)
nix-shell -p ghidra --run \
  "ghidra-analyzeHeadless ~/discord-re/ghidra_project discord_updater \
   -import ~/discord-re/DiscordDevelopment/updater_bootstrap -overwrite"

# step 2: run analysis scripts (see below)
nix-shell -p ghidra --run \
  "ghidra-analyzeHeadless ~/discord-re/ghidra_project discord_updater \
   -process updater_bootstrap -noanalysis \
   -scriptPath ~/discord-re/ghidra_scripts \
   -postScript AnalyzeUpdater.java"
```
AnalyzeUpdater.java (ghidra script - finds key string xrefs and decompiles referencing functions)
```java
// Analyze Discord updater_bootstrap - find key string xrefs and decompile
// @category Analysis

import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.app.decompiler.*;
import java.io.*;
import java.util.*;

public class AnalyzeUpdater extends GhidraScript {

    PrintWriter out;
    DecompInterface decomp;

    @Override
    public void run() throws Exception {
        out = new PrintWriter(new FileWriter(System.getProperty("user.home") + "/discord-re/analysis_output.txt"));

        Program program = currentProgram;
        Listing listing = program.getListing();
        FunctionManager funcMgr = program.getFunctionManager();
        ReferenceManager refMgr = program.getReferenceManager();

        decomp = new DecompInterface();
        decomp.openProgram(program);
        decomp.setOptions(new DecompileOptions());

        w("Total functions: " + funcMgr.getFunctionCount());

        // search memory for critical strings and trace back to functions
        Memory mem = program.getMemory();
        String[] patterns = {
            "/manifests/latest", "update_to_latest", "installer.db",
            "updater-client-worker", "failed to spawn updater thread",
            "invalid updater configuration", "Discord-Updater/1",
            "release_channel", "query_update_plan", "query_current_version",
            "pinned_update", "host_updates", "required_update",
            "distributions/", "set_manifests", "collect_garbage",
            "Blocked: Transition flag", "Mismatch between last update",
            "delta_manifest.json"
        };

        Set<String> funcAddrs = new LinkedHashSet<>();
        for (String pattern : patterns) {
            byte[] bytes = pattern.getBytes("UTF-8");
            Address found = mem.findBytes(mem.getMinAddress(), bytes, null, true, monitor);
            while (found != null) {
                ReferenceIterator refs = refMgr.getReferencesTo(found);
                while (refs.hasNext()) {
                    Reference ref = refs.next();
                    Function func = funcMgr.getFunctionContaining(ref.getFromAddress());
                    if (func != null) {
                        String addr = func.getEntryPoint().toString();
                        w("'" + pattern + "' @ " + found + " -> " + func.getName() + " @ " + addr);
                        funcAddrs.add(addr);
                    }
                }
                found = mem.findBytes(found.add(1), bytes, null, true, monitor);
            }
        }

        // decompile all discovered functions + their callers
        Set<String> decompiled = new HashSet<>();
        for (String addr : funcAddrs) {
            decompFunc(funcMgr, addr, decompiled);
        }
        for (String addr : new ArrayList<>(funcAddrs)) {
            try {
                Function func = funcMgr.getFunctionAt(
                    currentProgram.getAddressFactory().getAddress(addr));
                if (func != null) {
                    for (Function caller : func.getCallingFunctions(monitor)) {
                        decompFunc(funcMgr, caller.getEntryPoint().toString(), decompiled);
                    }
                }
            } catch (Exception e) {}
        }

        out.flush();
        out.close();
        decomp.dispose();
    }

    private void decompFunc(FunctionManager funcMgr, String addrStr, Set<String> done) {
        if (done.contains(addrStr)) return;
        done.add(addrStr);
        try {
            Address addr = currentProgram.getAddressFactory().getAddress(addrStr);
            Function func = funcMgr.getFunctionAt(addr);
            if (func == null) func = funcMgr.getFunctionContaining(addr);
            if (func != null) {
                DecompileResults r = decomp.decompileFunction(func, 120, monitor);
                if (r != null && r.decompileCompleted() && r.getDecompiledFunction() != null) {
                    String code = r.getDecompiledFunction().getC();
                    if (code != null) {
                        w("\n--- " + func.getName() + " @ " + func.getEntryPoint() + " ---");
                        w(code.length() > 15000 ? code.substring(0, 15000) + "\n[truncated]" : code);
                    }
                }
            }
        } catch (Exception e) {
            w("[error decompiling " + addrStr + ": " + e.getMessage() + "]");
        }
    }

    private void w(String s) { out.println(s); println(s); }
}
```
## what the binary actually is

it's a stripped Rust ELF (4.13 MB) built from Discord's internal `discord_updater/updater_client` crate. from the debug paths left in the binary:
```
/ci/build/discord/discord/discord_updater/updater_client/src/api.rs
/ci/build/discord/discord/discord_updater/updater_client/src/db.rs
/ci/build/discord/discord/discord_updater/updater_client/src/install.rs
/ci/build/discord/discord/discord_updater/updater_client/src/lib.rs
/ci/build/discord/discord/discord_updater/updater_client/src/query.rs
/ci/build/discord/discord/discord_updater/updater_client/src/repair.rs
/ci/build/discord/discord/discord_common/rust/delta_update/src/{lib,verify,apply}.rs
/ci/build/discord/discord/discord_common/rust/endsley_bsdiff/src/lib.rs
/ci/build/discord/discord/discord_common/rust/fs_utils/src/lib.rs
```
dependencies (from crate paths in the binary): `reqwest 0.12.24`, `hyper 1.8.1`, `tokio 1.48.0`, `rusqlite 0.30.0`, `h2 0.4.12`, `rustls 0.23.35`, `serde_json 1.0.145`, `url 2.5.7`, plus brotli decompression and bsdiff/zucchini for delta patching

## how it works

the shell wrapper (`discord-development`) calls it like:
```sh
$BOOTSTRAP $CONFIG_HOME/$DIR $DOWNLOAD $CHANNEL $CONFIG_HOME/$DIR
# e.g.: updater_bootstrap ~/.config/discorddevelopment https://updates.discord.com/ development ~/.config/discorddevelopment
```
there's no argument parsing library (no clap, structopt, getopts), it's just raw positional args

internally it spawns a `updater-client-worker` tokio thread, opens or creates `installer.db` with `PRAGMA locking_mode = EXCLUSIVE` (simple KV store, `CREATE TABLE key_values (key, value)` with JSON blobs), checks what's currently installed via `query_current_version`, then constructs the manifest URL as `<update_url>/distributions/app/manifests/latest?channel=<channel>&platform=linux&arch=x64` and sends a GET with `User-Agent: Discord-Updater/1`. after that it parses the manifest, runs `query_update_plan`, downloads the `full.distro` (brotli tar) or delta patches (bsdiff/zucchini), installs everything to `app-<version>/`, and writes state back to sqlite

## why `pinned_update` doesn't help us

I initially got excited when I saw `pinned_update` in the db state, dug into it pretty thoroughly. it gets serialized alongside `current_host`, `current_modules`, `running_update`, etc as a JSON blob in the `key_values` sqlite table. looking at the decompilation and the update flow though, it's part of the updater's internal state machine for resuming interrupted installs, like "we were in the middle of installing version X, pick it back up on restart"

the binary also creates the db fresh anyway (`SELECT count(*) FROM sqlite_master WHERE type='table'` and creates the table if missing) so there's no way to pre-seed it reliably. and even if you could, the manifest fetch still always hits `/manifests/latest` so `pinned_update` wouldn't influence what version gets fetched

## here is what I tested against the API
```bash
# the manifest API only supports "latest"
curl -s -H "User-Agent: Discord-Updater/1" \
  "https://updates.discord.com/distributions/app/manifests/latest?channel=development&platform=linux&arch=x64" \
  | jq '.full.host_version'
# [0, 0, 239]

# replacing "latest" with a version: 404
curl -s -o /dev/null -w "%{http_code}" -H "User-Agent: Discord-Updater/1" \
  "https://updates.discord.com/distributions/app/manifests/0.0.235?channel=development&platform=linux&arch=x64"
# 404

# adding version params: ignored, still returns latest
curl -s -H "User-Agent: Discord-Updater/1" \
  "https://updates.discord.com/distributions/app/manifests/latest?channel=development&platform=linux&arch=x64&host_version=0.0.235" \
  | jq '.full.host_version'
# [0, 0, 239]

# BUT: the CDN URLs are predictable and work for any version! yaaay!!
curl -s -o /dev/null -w "%{http_code}" \
  "https://development.dl2.discordapp.net/distro/app/development/linux/x64/0.0.235/full.distro"
# 200 (166MB)

curl -s -o /dev/null -w "%{http_code}" \
  "https://development.dl2.discordapp.net/distro/app/development/linux/x64/0.0.238/full.distro"
# 200 (166MB)
```
so the manifest API is "latest only" but the CDN happily serves any version you ask for if you know the URL pattern:
```
https://<branch>.dl2.discordapp.net/distro/app/<branch>/linux/x64/<version>/full.distro
https://<branch>.dl2.discordapp.net/distro/app/<branch>/linux/x64/<version>/<module>/<mod_ver>/full.distro
```
## only endpoints in the binary

from exhaustive string search, the binary only has two URL path fragments:
```
distributions/
/manifests/latest
```
concatenated at runtime as `<base_url>/distributions/app/manifests/latest`. no alternative endpoints, no `/manifests/<version>`, nothing *sigh*

## so basically...

the `updater_bootstrap` is intentionally a "fetch latest, always" tool, discord provides no version pinning mechanism whatsoever
