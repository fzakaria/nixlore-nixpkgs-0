From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polar: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:53:23 +0000
Message-ID: <595602.patch.2d11acf71aeb@nixpkgs.nixlore.dev>
In-Reply-To: <595602@nixpkgs.nixlore.dev>
References: <595602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595602/commits/2d11acf71aebeba662a42399ca276112bdacb9da
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/polar/package.nix b/pkgs/by-name/po/polar/package.nix
index 2d7fe84ab350..3838ab22f015 100644
--- a/pkgs/by-name/po/polar/package.nix
+++ b/pkgs/by-name/po/polar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   ruby,
   bundlerEnv,
   udevCheckHook,
@@ -39,6 +40,7 @@ stdenv.mkDerivation {
     done
   '';
   buildInputs = [
+    bashNonInteractive
     gems
     ruby
   ];
@@ -47,6 +49,8 @@ stdenv.mkDerivation {
     udevCheckHook
   ];
 
+  strictDeps = true;
+
   doInstallCheck = true;
 
   # See: https://wiki.nixos.org/wiki/Packaging/Ruby
@@ -71,6 +75,8 @@ stdenv.mkDerivation {
         done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command-line tools to interact with Polar watches";
     longDescription = ''
