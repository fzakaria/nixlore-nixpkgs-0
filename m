From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tmux-sessionizer: 0.4.5 -> 0.5.0
Date: Sun, 03 Aug 2025 12:35:27 +0000
Message-ID: <430621.patch.670a072307f7@nixpkgs.nixlore.dev>
In-Reply-To: <430621@nixpkgs.nixlore.dev>
References: <430621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430621/commits/670a072307f717197c7db3a7cfafa3a951ddf208
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index 223edf4353ee..0a6b02e75fc7 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   stdenv,
   rustPlatform,
-  openssl,
   pkg-config,
   testers,
   tmux-sessionizer,
@@ -12,7 +11,7 @@
 let
 
   name = "tmux-sessionizer";
-  version = "0.4.5";
+  version = "0.5.0";
 
 in
 rustPlatform.buildRustPackage {
@@ -23,24 +22,20 @@ rustPlatform.buildRustPackage {
     owner = "jrmoulton";
     repo = name;
     rev = "v${version}";
-    hash = "sha256-uoSm9oWZSiqwsg7dVVMay9COL5MEK3a5Pd+D66RzzPM=";
+    hash = "sha256-6eMKwp5639DIyhM6OD+db7jr4uF34JSt0Xg+lpyIPSI=";
   };
 
-  cargoHash = "sha256-fd0IEORqnqxKN9zisXTT0G8CwRNVsGd3HZmCVY5DKsM=";
+  cargoHash = "sha256-gIsqHbCmfYs1c3LPNbE4zLVjzU3GJ4MeHMt0DC5sS3c=";
 
   passthru.tests.version = testers.testVersion {
     package = tmux-sessionizer;
     version = version;
   };
 
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     pkg-config
     installShellFiles
   ];
-  buildInputs = [ openssl ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tms \
