From: "Fenhl" <fenhl@fenhl.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portablemc: fix build with system zstd
Date: Mon, 09 Nov 2026 18:43:18 +0000
Message-ID: <585630.patch.264103af0785@nixpkgs.nixlore.dev>
In-Reply-To: <585630@nixpkgs.nixlore.dev>
References: <585630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585630/commits/264103af0785589cde6e9f15b493ca5860385751
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portablemc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index 940320b38f91..d20f1916d12b 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  zstd,
 
   makeWrapper,
 
@@ -109,7 +110,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     nativeBuildInputs = [ pkg-config ];
 
-    buildInputs = [ openssl ];
+    buildInputs = [
+      openssl
+      zstd
+    ];
   };
 
   strictDeps = true;
