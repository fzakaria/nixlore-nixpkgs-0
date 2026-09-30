From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.zesty: 0.2 -> 0.3
Date: Wed, 30 Sep 2026 10:11:12 +0000
Message-ID: <568563.patch.6806b0d3e33a@nixpkgs.nixlore.dev>
In-Reply-To: <568563@nixpkgs.nixlore.dev>
References: <568563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568563/commits/6806b0d3e33a1df5336c001c238dea25c758d53c
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ze/zesty/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
index 8fc983ca02bc..863a25d8d2c5 100644
--- a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
@@ -8,13 +8,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "zesty";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "nico-robert";
     repo = "zesty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1K3E9rQAXEXegLjp2mZTzwyDXq3lMpDr0DB4I+ACH08=";
+    hash = "sha256-TT6NXE2gNVoXrlVONvndrAkoUKH3kEZbuE9ncR37itc=";
   };
 
   propagatedBuildInputs = [
@@ -25,10 +25,14 @@ mkTclDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 -t $out/lib/zesty/ *.tcl
+    cp -r src $out/lib/zesty/src
+    install -Dm644 -t $out/doc/zesty/examples/ examples/*.tcl
 
     runHook postInstall
   '';
 
+  tclRequiresCheck = [ "zesty" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
