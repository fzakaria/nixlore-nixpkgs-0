From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/nix-builder-vm: use writeTextFile directly
Date: Mon, 16 Feb 2026 21:16:01 +0000
Message-ID: <491160.patch.615f7910c298@nixpkgs.nixlore.dev>
In-Reply-To: <491160@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160/commits/615f7910c298a17e8b32b06c9ca9055403131284
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `writeShellScriptBin` + `overrideAttrs` with a direct
`writeTextFile` call, which accepts `meta` and `passthru` natively.
This removes the need for both `overrideAttrs` and `pos = __curPos`.
---
 nixos/modules/profiles/nix-builder-vm.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 3bb9953cf28c..e34360f7f339 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -218,27 +218,34 @@ in
           KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}
         '';
 
-        script = hostPkgs.writeShellScriptBin "create-builder" ''
+      in
+      hostPkgs.writeTextFile {
+        name = "create-builder";
+        executable = true;
+        destination = "/bin/create-builder";
+        text = ''
+          #!${hostPkgs.runtimeShell}
           set -euo pipefail
           export KEYS="''${KEYS:-./keys}"
           ${lib.getExe add-keys}
           ${lib.getExe run-builder}
         '';
-
-      in
-      script.overrideAttrs (old: {
-        pos = __curPos; # sets meta.position to point here; see script binding above for package definition
-        meta = (old.meta or { }) // {
+        checkPhase = ''
+          ${hostPkgs.stdenv.shellDryRun} "$target"
+        '';
+        meta = {
+          mainProgram = "create-builder";
+          description = "Create a Linux builder VM for macOS";
           platforms = lib.platforms.darwin;
         };
-        passthru = (old.passthru or { }) // {
+        passthru = {
           # Let users in the repl inspect the config
           nixosConfig = config;
           nixosOptions = options;
 
           inherit add-keys run-builder;
         };
-      });
+      };
 
     system = {
       # To prevent gratuitous rebuilds on each change to Nixpkgs
