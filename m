From: "barsikus007" <barsikus07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcompare: 5.2.4.32425 -> 5.2.7.32913, fix wayland and timezone crash
Date: Fri, 30 Oct 2026 09:55:18 +0000
Message-ID: <580901.patch.47aec6fd0c67@nixpkgs.nixlore.dev>
In-Reply-To: <580901@nixpkgs.nixlore.dev>
References: <580901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580901/commits/47aec6fd0c674847ba90e5c4377c29c94a97b0e1
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcompare/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
index 5ead16ad0a95..bc4b344fb1ef 100644
--- a/pkgs/by-name/bc/bcompare/package.nix
+++ b/pkgs/by-name/bc/bcompare/package.nix
@@ -15,19 +15,19 @@
 
 let
   pname = "bcompare";
-  version = "5.2.4.32425";
+  version = "5.2.7.32913";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://www.scootersoftware.com/files/bcompare-${version}_amd64.deb";
-      sha256 = "sha256-gXmz7ZgTLPNzqckzKV7r+B8V0oS10/GQNTM0/0EYs3s=";
+      hash = "sha256-eIPukT6BtXe8CS5EUeaz2xOPMSJ+bt/CtYpdOs0VcfQ=";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://www.scootersoftware.com/files/BCompareOSX-${version}.zip";
-      sha256 = "sha256-CzAARAKDBSORI/zCELEdA8VRdWXHq+sMHGPkr3wV+G8=";
+      hash = "sha256-djhYz2ZadvZEasMZQjsedoMvAXyykMJvZeZu/HE3TCc=";
     };
   };
 
@@ -67,12 +67,18 @@ let
         substituteInPlace $out/bin/bcompare \
           --replace-fail "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
           --replace-fail "ldd" "${glibc.bin}/bin/ldd" \
-          --replace-fail "/bin/bash" "${runtimeShell}"
+          --replace-fail "/bin/bash" "${runtimeShell}" \
+          --replace-fail "QT_QPA_PLATFORM=xcb" 'QT_QPA_PLATFORM="''${QT_QPA_PLATFORM:-wayland;xcb}"'
 
         substituteInPlace $out/lib/beyondcompare/bcmount.sh \
           --replace-fail "python3" "${python.interpreter}"
       '';
 
+      postFixup = ''
+        # redirect /usr/share/zoneinfo to /etc/zoneinfo (exact 19 bytes) to fix profiles hang
+        sed --in-place "s|/usr/share/zoneinfo|/etc/./././zoneinfo|g" $out/lib/beyondcompare/BCompare
+      '';
+
       nativeBuildInputs = [
         autoPatchelfHook
         gobject-introspection
