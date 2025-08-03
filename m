From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tmux-sessionizer: use finalAttrs
Date: Sun, 03 Aug 2025 12:35:28 +0000
Message-ID: <430621.patch.5c50fa8fbaeb@nixpkgs.nixlore.dev>
In-Reply-To: <430621@nixpkgs.nixlore.dev>
References: <430621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430621/commits/5c50fa8fbaebb3f780e21935daf2afc61141f2a2
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index 0a6b02e75fc7..3a05d32d4215 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -8,20 +8,14 @@
   tmux-sessionizer,
   installShellFiles,
 }:
-let
-
-  name = "tmux-sessionizer";
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tmux-sessionizer";
   version = "0.5.0";
 
-in
-rustPlatform.buildRustPackage {
-  pname = name;
-  inherit version;
-
   src = fetchFromGitHub {
     owner = "jrmoulton";
-    repo = name;
-    rev = "v${version}";
+    repo = "tmux-sessionizer";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-6eMKwp5639DIyhM6OD+db7jr4uF34JSt0Xg+lpyIPSI=";
   };
 
@@ -29,7 +23,7 @@ rustPlatform.buildRustPackage {
 
   passthru.tests.version = testers.testVersion {
     package = tmux-sessionizer;
-    version = version;
+    version = finalAttrs.version;
   };
 
   nativeBuildInputs = [
@@ -54,4 +48,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "tms";
   };
-}
+})
