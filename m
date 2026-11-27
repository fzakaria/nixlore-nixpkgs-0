From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elan: 4.3.0 -> 4.4.0
Date: Fri, 27 Nov 2026 23:31:30 +0000
Message-ID: <594387.patch.f745d256eeb0@nixpkgs.nixlore.dev>
In-Reply-To: <594387@nixpkgs.nixlore.dev>
References: <594387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594387/commits/f745d256eeb0688c5b5ce94f0c0d96a0e50d2a3d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/el/elan/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/el/elan/package.nix b/pkgs/by-name/el/elan/package.nix
index 5e40cdbc47ae..ba794b522b5b 100644
--- a/pkgs/by-name/el/elan/package.nix
+++ b/pkgs/by-name/el/elan/package.nix
@@ -12,20 +12,22 @@
   fetchFromGitHub,
   rustPlatform,
   libiconv,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "elan";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "elan";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-orv3zXRxDfm5eY7zZ3btzJy/dAZUrqaujogud4zbtto=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PvxX6Ob+MLFVZYuDM1cPSDOVKyDXN0mPHJicdu3KhHM=";
   };
 
-  cargoHash = "sha256-lasllf+bLfMRWMh4cnp2EXDm446MJ8G+TT1ZbnrHgfE=";
+  cargoHash = "sha256-n831U4SwgeZqc3GQvpsuHrnPMwIYdDvGg2aR6PclDC8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -81,6 +83,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     $out/bin/elan completions zsh >  "$out/share/zsh/site-functions/_elan"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Small tool to manage your installations of the Lean theorem prover";
     homepage = "https://github.com/leanprover/elan";
