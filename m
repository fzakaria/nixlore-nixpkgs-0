From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bant: compile with bazel 9
Date: Sun, 08 Nov 2026 08:18:22 +0000
Message-ID: <584859.patch.780a8e9ba4e4@nixpkgs.nixlore.dev>
In-Reply-To: <584859@nixpkgs.nixlore.dev>
References: <584859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584859/commits/780a8e9ba4e47ef082356e675122825ace4905fc
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bazel_7 is getting deprecated, so switch to latest bazel.
This is now possible after #578925

Another advantage: we only need one derivation hash accross
platforms.
---
 pkgs/by-name/ba/bant/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 94fe3c4ac270..162b438e039c 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -3,19 +3,18 @@
   stdenv,
   buildBazelPackage,
   fetchFromGitHub,
-  bazel_7,
+  bazel_9,
   jdk,
   nix-update-script,
   cctools,
 }:
 
 let
-  system = stdenv.hostPlatform.system;
   registry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
-    rev = "dc643526b97838ffe421b833dd8b9c95e71702e8";
-    hash = "sha256-SLtrNU5uEt8rRJDUdV/IaI37CujsTHLlE31l2zYoRss=";
+    rev = "0aeaaaeee4bb913e21853a0ee0b935b2c114ae3f";
+    hash = "sha256-OZjzzwO2+SmlhJvkTaW26gNvmZx0amCLF6e6MGJkRlI=";
   };
 in
 buildBazelPackage rec {
@@ -42,24 +41,14 @@ buildBazelPackage rec {
     patchShebangs scripts/create-workspace-status.sh
   '';
 
-  removeRulesCC = false;
-
   fetchAttrs = {
-    preInstall = ''
-      rm -rf $bazelOut/external/rules_shell~~sh_configure~local_config_shell
-    '';
-    hash =
-      {
-        aarch64-linux = "sha256-E70F3D7HGsyV0bPd0zbRTytx1UCHyEuNKObaG2eRy8A=";
-        x86_64-linux = "sha256-E9XAKrt16DOAne3/wY9PwWIM61YX0fWs8x1hqF3YJSU=";
-      }
-      .${system} or (throw "No hash for system: ${system}");
+    hash = "sha256-znKO+g3QRSWOTmSQUcSN9jrEGeUFPVCwoeWnGS7Biek=";
   };
 
   nativeBuildInputs = [
     jdk
   ];
-  bazel = bazel_7;
+  bazel = bazel_9;
 
   bazelBuildFlags = [ "-c opt" ];
   bazelTestTargets = [ "//..." ];
