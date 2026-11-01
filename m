From: "JyJyJcr" <82190170+JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlMinimal: add optional Apple SecTrust support
Date: Sun, 01 Nov 2026 15:55:13 +0000
Message-ID: <581814.patch.daa2d86d7d9e@nixpkgs.nixlore.dev>
In-Reply-To: <581814@nixpkgs.nixlore.dev>
References: <581814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581814/commits/daa2d86d7d9e9e13dba3c8fd40b923006065e5f7
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index f30e69b78bbe..b25b4f616885 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -55,6 +55,7 @@
   zlib,
   zstdSupport ? false,
   zstd,
+  applesectrustSupport ? false,
 
   # for passthru.tests
   coeurl,
@@ -227,6 +228,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gnutlsSupport && !stdenv.hostPlatform.isDarwin) [
     "--with-ca-path=/etc/ssl/certs"
+  ]
+  ++ lib.optionals (applesectrustSupport && stdenv.hostPlatform.isDarwin) [
+    "--with-apple-sectrust"
   ];
 
   # takes 14 minutes on a 24 core and because many other packages depend on curl
