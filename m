From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmiview: 2.21.0 -> 2.23.0; enable TLSv1 for older hosts
Date: Fri, 21 Nov 2025 04:09:35 +0000
Message-ID: <463634.patch.d8a986d7fb94@nixpkgs.nixlore.dev>
In-Reply-To: <463634@nixpkgs.nixlore.dev>
References: <463634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463634/commits/d8a986d7fb940ad399c50fda867b799e55a2d283
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmiview/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ip/ipmiview/package.nix b/pkgs/by-name/ip/ipmiview/package.nix
index 82c1de7528b8..6fcb79244f51 100644
--- a/pkgs/by-name/ip/ipmiview/package.nix
+++ b/pkgs/by-name/ip/ipmiview/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation rec {
   pname = "IPMIView";
-  version = "2.21.0";
-  buildVersion = "221118";
+  version = "2.23.0";
+  buildVersion = "250519";
 
   src = fetchurl {
-    url = "https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";
-    hash = "sha256-ZN0vadGbjGj9U2wPqvHLjS9fsk3DNCbXoNvzUfnn8IM=";
+    url = "https://www.supermicro.com/Bios/sw_download/960/IPMIView_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";
+    hash = "sha256-MpgBReek891jBgbX7HvNAKzBqwKMO2qdkuqrEV90oI0=";
   };
 
   nativeBuildInputs = [
@@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
       patchelf --set-rpath "${gcc.cc}/lib:$out/jre/lib/jli" --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./jre/bin/java
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./BMCSecurity/${stunnelBinary}
 
+      # Enable TLSv1 to connect to older hosts
+      substituteInPlace jre/conf/security/java.security \
+        --replace-fail "SSLv3, TLSv1, TLSv1.1," "SSLv3,"
+
       runHook postBuild
     '';
 
@@ -101,7 +105,10 @@ stdenv.mkDerivation rec {
       binaryNativeCode
     ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ vlaci ];
+    maintainers = with maintainers; [
+      vlaci
+      xddxdd
+    ];
     platforms = [
       "x86_64-linux"
       "i686-linux"
