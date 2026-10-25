From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.3 -> 1.14.4
Date: Sun, 25 Oct 2026 01:12:20 +0000
Message-ID: <578589.patch.029440a6d74e@nixpkgs.nixlore.dev>
In-Reply-To: <578589@nixpkgs.nixlore.dev>
References: <578589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578589/commits/029440a6d74ed9a84992966496f0f172533e8afd
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index d0408d6c00c7..8aaad03e860e 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.3";
+  version = "1.14.4";
 
   __structuredAttrs = true;
 
@@ -28,27 +28,21 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cy95gViVKmMYSXTKDbOxCOna7nBJ2b7/b8min1hZ2mM=";
+    hash = "sha256-1tP0gXUTLGVR32c11nypsZSx2FtBOmKMTJkt+7j/fJU=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
   # TODO: Remove once upstream updates its bundled CA certificates.
   postPatch = ''
-    for cert in \
-      "AAA Certificate Services" \
-      "emSign ECC Root CA - G3" \
-      "emSign Root CA - C1" \
-      "emSign ECC Root CA - C3"; do
-      grep -Fxq "// $cert" common/certificate/mozilla.go
-    done
+    grep -Fxq "// AAA Certificate Services" common/certificate/mozilla.go
     grep -Fq '// CN=emSign ECC Root CA - G3;' common/certificate/chrome.go
 
     sed -i -E \
-      '/^\/\/ (CN=)?(AAA Certificate Services|emSign ECC Root CA - G3|emSign Root CA - C1|emSign ECC Root CA - C3)(;|$)/,/^-----END CERTIFICATE-----$/d' \
+      '/^\/\/ (CN=)?(AAA Certificate Services|emSign ECC Root CA - G3)(;|$)/,/^-----END CERTIFICATE-----$/d' \
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-wWe4aUpiCD+wgsj7YPJYVER7PxfgUbVTAhjarEzLtTc=";
+  vendorHash = "sha256-xZWWzvyTrbaxqHG1UdKOVLOd5dPf9z6JfPJf3WeTm5Y=";
 
   tags = [
     "with_gvisor"
