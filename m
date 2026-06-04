From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tclPackages.rl_json: use tclRequiresCheck
Date: Thu, 04 Jun 2026 09:39:05 +0000
Message-ID: <527901.patch.12be4dc500ea@nixpkgs.nixlore.dev>
In-Reply-To: <527901@nixpkgs.nixlore.dev>
References: <527901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527901/commits/12be4dc500eaf75db5c7f16cbf9a94f1a1682930
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index 67a9717397ac..f1a12aaefb51 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     tcl.tclPackageHook
+    tcl.tclRequiresCheckHook
     pandoc
   ];
 
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  tclRequiresCheck = [ "rl_json" ];
+
   meta = {
     homepage = "https://github.com/RubyLane/rl_json";
     description = "Tcl extension for fast json manipulation";
