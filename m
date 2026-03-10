From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edid-generator: use structuredAttrs instead of passAsFile
Date: Tue, 10 Mar 2026 16:15:36 +0000
Message-ID: <498576.patch.443bd3da02e0@nixpkgs.nixlore.dev>
In-Reply-To: <498576@nixpkgs.nixlore.dev>
References: <498576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498576/commits/443bd3da02e08db79f557b0080e0234492058725
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edid-generator/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edid-generator/package.nix b/pkgs/by-name/ed/edid-generator/package.nix
index 6eb7f2f594da..0f642829f034 100644
--- a/pkgs/by-name/ed/edid-generator/package.nix
+++ b/pkgs/by-name/ed/edid-generator/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation {
     patchShebangs modeline2edid
   '';
 
-  passAsFile = [ "modelines" ];
   clean = false;
   modelines = "";
 
@@ -51,7 +50,7 @@ stdenv.mkDerivation {
     runHook preConfigure
 
     test "$clean" != 1 || rm *x*.S
-    ./modeline2edid - <"$modelinesPath"
+    echo "$modelines" | ./modeline2edid -
 
     for file in *.S ; do
       echo "--- generated file: $file"
@@ -78,6 +77,8 @@ stdenv.mkDerivation {
     install -Dm 444 *.bin -t "$out/lib/firmware/edid"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Hackerswork to generate an EDID blob from given Xorg Modelines";
     homepage = "https://github.com/akatrevorjay/edid-generator";
