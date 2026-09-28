From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joypixels: Fix license
Date: Mon, 28 Sep 2026 17:30:24 +0000
Message-ID: <567953.patch.26486f5e3200@nixpkgs.nixlore.dev>
In-Reply-To: <567953@nixpkgs.nixlore.dev>
References: <567953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567953/commits/26486f5e32003e04c20916981fcae3d599278bff
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joypixels/package.nix | 28 ++++++++-------------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
index 0dcd10dc8f47..00229fc6b659 100644
--- a/pkgs/by-name/jo/joypixels/package.nix
+++ b/pkgs/by-name/jo/joypixels/package.nix
@@ -23,18 +23,19 @@ let
       fontFile = "joypixels-android.ttf";
     };
 
-  joypixels-free-license = {
-    spdxId = "LicenseRef-JoyPixels-Free";
+  joypixels-free-license = lib.licenses.mkLicense {
+    shortName = "JoyPixels-Free";
     fullName = "JoyPixels Free License Agreement";
     url = "https://cdn.joypixels.com/free-license.pdf";
     free = false;
   };
 
-  joypixels-license-appendix = with systemSpecific; {
-    spdxId = "LicenseRef-JoyPixels-NixOS-Appendix";
-    fullName = "JoyPixels ${capitalized} License Appendix";
-    url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";
+  joypixels-license-appendix = lib.licenses.mkLicense {
+    shortName = "JoyPixels-NixOS-Appendix";
+    fullName = "JoyPixels ${systemSpecific.capitalized} License Appendix";
+    url = "https://cdn.joypixels.com/distributions/${systemSpecific.systemTag}/appendix/joypixels-license-appendix.pdf";
     free = false;
+    redistributable = true;
   };
 
   throwLicense = throw ''
@@ -101,20 +102,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.joypixels.com/fonts";
     hydraPlatforms = [ ]; # Just a binary file download, nothing to cache.
-    license =
-      let
-        free-license = joypixels-free-license;
-        appendix = joypixels-license-appendix;
-      in
-      with systemSpecific;
-      {
-        spdxId = "LicenseRef-JoyPixels-Free-with-${capitalized}-Appendix";
-        fullName = "${free-license.fullName} with ${appendix.fullName}";
-        url = free-license.url;
-        appendixUrl = appendix.url;
-        free = false;
-        redistributable = true;
-      };
+    license = lib.licenses.WITH joypixels-free-license joypixels-license-appendix;
     maintainers = with lib.maintainers; [
       toonn
       jtojnar
