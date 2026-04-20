From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] webex: switch to `_7zz` and auto unpack
Date: Mon, 20 Apr 2026 18:54:33 +0000
Message-ID: <511832.patch.110024c3516d@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/110024c3516db0aac83721d611f924c35f582249
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index aa6bdf928fc4..6ea2503a17ef 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -49,7 +49,7 @@
   libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
-  p7zip,
+  _7zz,
   onetbb,
   wayland,
   libxscrnsaver,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    p7zip
+    _7zz
   ];
 
   buildInputs = [
@@ -122,11 +122,6 @@ stdenv.mkDerivation rec {
 
   libPath = "$out/opt/Webex/lib:$out/opt/Webex/bin:${lib.makeLibraryPath buildInputs}";
 
-  unpackPhase = ''
-    7z x $src
-    mv Webex_ubuntu/opt .
-  '';
-
   postPatch = ''
     substituteInPlace opt/Webex/bin/webex.desktop --replace /opt $out/opt
   '';
