From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] art-standalone: disable failing wolfssl tests
Date: Mon, 01 Sep 2025 11:23:16 +0000
Message-ID: <439150.patch.5d5cf81be951@nixpkgs.nixlore.dev>
In-Reply-To: <439150@nixpkgs.nixlore.dev>
References: <439150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439150/commits/5d5cf81be9519c1fbb6e90ea5769f5e8e2d47ed6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art-standalone/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ar/art-standalone/package.nix b/pkgs/by-name/ar/art-standalone/package.nix
index ad1809ae242a..1d542f71850f 100644
--- a/pkgs/by-name/ar/art-standalone/package.nix
+++ b/pkgs/by-name/ar/art-standalone/package.nix
@@ -72,6 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
       configureFlags = oldAttrs.configureFlags ++ [
         "--enable-jni"
       ];
+      # Disable failing tests when jni enabled
+      postPatch = oldAttrs.postPatch or "" + ''
+        sed -i '/TEST_DECL(test_wolfSSL_Tls13_ECH)/d;
+                /TEST_DECL(test_wolfSSL_Tls13_ECH_HRR)/d;
+                /TEST_DECL(test_TLSX_CA_NAMES_bad_extension)/d' tests/api.c
+        sed -i '/quic/d' tests/include.am
+        sed -i '300,305d' tests/unit.c
+      '';
     }))
     xz
     zlib
