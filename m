From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ameba-ls: add updateScript
Date: Wed, 26 Aug 2026 18:47:52 +0000
Message-ID: <556801.patch.9de483fdcde9@nixpkgs.nixlore.dev>
In-Reply-To: <556801@nixpkgs.nixlore.dev>
References: <556801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556801/commits/9de483fdcde9dcf4500acc86acdbeef9d178645a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba-ls/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
index dffc19c77281..e4e270f454a3 100644
--- a/pkgs/by-name/am/ameba-ls/package.nix
+++ b/pkgs/by-name/am/ameba-ls/package.nix
@@ -3,6 +3,11 @@
   fetchFromGitHub,
   crystal_1_15,
   versionCheckHook,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  writeShellScript,
+  crystal2nix,
+  runCommand,
 }:
 
 let
@@ -45,6 +50,38 @@ crystal.buildCrystalPackage rec {
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/ameba-ls";
 
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--use-github-releases"
+          "--src-only"
+        ];
+      })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "ameba-ls.shardLock" "${toString ./.}/shard.lock")
+        // {
+          supportedFeatures = [ ];
+        }
+      )
+      {
+        command = [
+          (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}")
+          ./.
+        ];
+      }
+      {
+        command = [
+          "rm"
+          "${toString ./.}/shard.lock"
+        ];
+      }
+    ];
+    shardLock = runCommand "shard.lock" { inherit src; } ''
+      cp "$src/shard.lock" "$out"
+    '';
+  };
+
   meta = {
     description = "Crystal language server powered by Ameba linter";
     homepage = "https://github.com/crystal-ameba/ameba-ls";
