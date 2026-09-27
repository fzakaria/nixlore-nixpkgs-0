From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Sun, 27 Sep 2026 08:39:50 +0000
Message-ID: <563623.c5854275593@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5854275593
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Ghidra 12.1.4 is not bit-for-bit reproducible

Ghidra 12.1.4 produces different output when the same build is performed twice, I observed this while building the nixpkgs Ghidra 12.1.4 package and running Nix's reproducibility check:
```text
>> git status --short
                                                          git log -1 --oneline
                                                          git rev-parse HEAD
0b32a27a61df (HEAD -> ghidra-12.1.4-review, origin/master, origin/ghidra-12.1.4-review, origin/HEAD) ghidra: 12.1.2 -> 12.1.4
0b32a27a61df5a30e75a1b2c532386ceac03de8b

>> nix-store --realise "$GHIDRA_DRV" --check -K 2>&1 | tee /tmp/ghidra-repro.log
...
(...build process here...)
...
note: keeping build directory "/nix/var/nix/builds/nix-419012-4207670093/build"
error: derivation '/nix/store/c9y2axwzjzhmqmx9sp9gq5fds7y2fxwj-ghidra-12.1.4.drv' may not be deterministic: output "/nix/store/wmqm7mxfis3i0q5k9mh36v5mp648rqhg-ghidra-12.1.4" differs from "/nix/store/wmqm7mxfis3i0q5k9mh36v5mp648rqhg-ghidra-12.1.4.check"
```
### Observed source of nondeterminism

The generated JavaHelp files contain the current wall-clock time. Comparing the two realizations shows:
```diff
-<!-- HelpSet auto-generated on Sun Sep 27 07:38:35 UTC 2026 -->
+<!-- HelpSet auto-generated on Sun Sep 27 07:57:23 UTC 2026 -->
```
The same timestamp difference occurs in:
```text
help/Base_HelpSet.hs
help/Base_map.xml
help/Base_TOC.xml
```
These files are contained in `Base.jar`, so the timestamp changes result in different JAR contents and therefore different final build outputs.

Full diff: [ghidra-help-diff.txt](https://github.com/user-attachments/files/32696508/ghidra-help-diff.txt)

The observed causal chain is:
```text
current wall-clock time
        ↓
generated JavaHelp file
        ↓
Base.jar
        ↓
different bytes between builds
        ↓
Nix --check reports non-deterministic output
```
### Potential source in the build scripts

The upstream [`build.gradle`](https://github.com/NationalSecurityAgency/ghidra/blob/master/build.gradle) defines helper functions that obtain the current date/time using `new Date()`:
```groovy
def getCurrentDate() {
    def date = new Date()
    def formattedDate = date.format('yyyyMMdd')
    return formattedDate
}

def getCurrentDateTime() {
    def date = new Date()
    def formattedDate = date.format('yyyyMMdd-HHmm')
    return formattedDate
}

def getCurrentDateTimeLong() {
    def date = new Date()
    def formattedDate = date.format('yyyy-MMM-dd HHmm z')
    return formattedDate
}
```
Yet another upcoming upstream fix, I guess??? I'll probably open an issue to ask for the reason why the timestamp is implemented.
(_Assisted by: GPT-5.6 Luna_)
