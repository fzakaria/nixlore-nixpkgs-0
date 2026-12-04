From: "arturaz" <arturaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.plugins.addPlugins: fails on darwin due to $out/bin/* launcher still referencing original IDE
Date: Fri, 04 Dec 2026 23:17:08 +0000
Message-ID: <597713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597713
X-GitHub-Login: arturaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On darwin, `jetbrains.plugins.addPlugins` fails for every IDE with a `disallowedReferences` error:
```
error: output '/nix/store/...-idea-with-plugins-2026.3' is not allowed to refer to the following paths:
         /nix/store/...-intellij-idea-2026.3
```
### Cause

On darwin, `pkgs/applications/editors/jetbrains/bin/darwin.nix` writes a launcher script at `$out/bin/<name>`, outside the `.app` bundle, which contains the store path of the IDE:
```sh
open -na '/nix/store/...-intellij-idea-2026.3/Applications/IntelliJ IDEA.app' --args "$@"
```
In `pkgs/applications/editors/jetbrains/plugins/default.nix` (line 73 on `master`), `addPlugins` copies the IDE and replaces the path of `${ide}` with `$out` only in `$out/${rootDir}/bin/*`:
```nix
for exe in $out/${rootDir}/bin/*; do
```
On darwin, `rootDir` is `Applications/<product>.app/Contents`, so `$out/bin/<name>` keeps the store path of the IDE without plugins, and `disallowedReferences = [ ide ]` fails the build. (Without `disallowedReferences`, the launcher would open the IDE without plugins.)

### Suggested fix

In `pkgs/applications/editors/jetbrains/plugins/default.nix`, also include `$out/bin/*` in the loop on darwin:
```nix
for exe in $out/${rootDir}/bin/* ${lib.optionalString stdenv.hostPlatform.isDarwin "$out/bin/*"}; do
```
Related: #417186 (fixed the Linux case, cc @soyouzpanda).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597713
