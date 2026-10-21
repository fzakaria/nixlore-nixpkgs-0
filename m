From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cronet-go: remove distrust certs
Date: Wed, 21 Oct 2026 20:05:41 +0000
Message-ID: <576980.patch.6304463cb0fc@nixpkgs.nixlore.dev>
In-Reply-To: <576980@nixpkgs.nixlore.dev>
References: <576980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576980/commits/6304463cb0fc7fa1cd0bb95ea6e1210dded072f3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cronet-go/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
index 7563a7bb2435..17478694f4d3 100644
--- a/pkgs/by-name/cr/cronet-go/package.nix
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -52,6 +52,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs --build naiveproxy/src/build/toolchain/apple/linker_driver.py
+
+    sslDir="naiveproxy/src/net/data/ssl/chrome_root_store"
+    # Check existence
+    grep -Fq '# CN=emSign ECC Root CA - G3,' "$sslDir/root_store.textproto"
+    grep -Fxq '# 86a1ecba089c4a8d3bbe2734c612ba341d813e043cf9e8a862cd5c57a36bbe6b' "$sslDir/root_store.certs"
+    # Remove emSign ECC Root CA - G3 from root store, which is compromised.
+    sed -i '/^# CN=emSign ECC Root CA - G3,/,/^}/d' "$sslDir/root_store.textproto"
+    sed -i \
+      '/^# 86a1ecba089c4a8d3bbe2734c612ba341d813e043cf9e8a862cd5c57a36bbe6b$/,/^-----END CERTIFICATE-----$/d' \
+      "$sslDir/root_store.certs"
   '';
 
   nativeBuildInputs = [
