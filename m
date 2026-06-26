From: "sspeaks" <sspeaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: does not launch on amd64-linux
Date: Fri, 26 Jun 2026 22:48:21 +0000
Message-ID: <535698.c4813926339@nixpkgs.nixlore.dev>
In-Reply-To: <535698@nixpkgs.nixlore.dev>
References: <535698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535698#issuecomment-4813926339
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a garbage-collection issue with the staged Discord module symlinks, and it's **already fixed on `master` by #530640** — it just hasn't been backported to 26.05 yet.

### Root cause

On Linux, the Discord launcher runs a `discord-stage-modules` script (`stageModules` in `pkgs/.../discord/linux.nix`) that symlinks `~/.config/discord/<version>/modules/<module>` → the corresponding paths inside the **current** Discord build's Nix store output, so Discord's module loader can resolve `require('discord_desktop_core')` and friends. On 26.05 it only (re)creates those links when `installed.json` is missing:
```bash
modules_dir=".../discord/${version}/modules"
if [ ! -f "$modules_dir/installed.json" ]; then
  mkdir -p "$modules_dir"
  for m in ...; do ln -sfn "$store_modules/$m" "$modules_dir/$m"; done
  echo '...' > "$modules_dir/installed.json"
fi
```
Because that directory is keyed by Discord **version**, running `nix-collect-garbage --delete-old` (which you mentioned doing) deletes the old build that those links point at. The links are now dangling, but since `installed.json` still exists the script never repairs them — so `require('discord_desktop_core')` fails with `Cannot find module 'discord_desktop_core'`, exactly as in your log (`splashScreen.launchMainWindow: false` → `fatal: Error: Cannot find module 'discord_desktop_core'`).

### Immediate workaround

Delete the stale module dir and relaunch; the launcher recreates the links against the live build:
```bash
rm -rf ~/.config/discord/*/modules
discord
```
### Proper fix

#530640 (merged to `master`) changes `stageModules` to `rm -rf "$modules_dir"` and recreate the links on **every** launch, so they always point at the live store path and survive GC. This needs to be **backported to `release-26.05`**; there is currently no backport PR or label for it.

I reproduced the mechanism with the 26.05 vs. `master` `stageModules` logic in a sandbox: after GC deletes the original build, the 26.05 logic leaves the symlink dangling **and** skips recreation (because `installed.json` is present), while the `master` logic recreates it correctly and Discord resolves the module again.
