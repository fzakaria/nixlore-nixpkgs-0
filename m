From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: fix Darwin build
Date: Sat, 05 Sep 2026 14:35:34 +0000
Message-ID: <560219.patch.d39f4779a3b2@nixpkgs.nixlore.dev>
In-Reply-To: <560219@nixpkgs.nixlore.dev>
References: <560219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560219/commits/d39f4779a3b21c066e086effab0a3c02f61fb677
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index add1da6b90c1..94a68528777c 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -8,6 +8,7 @@
   bzip2,
   curlMinimal,
   expat,
+  iconv,
   libarchive,
   libuv,
   ncurses,
@@ -125,7 +126,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional useOpenSSL openssl
   ++ lib.optional cursesUI ncurses
-  ++ lib.optional qt5UI qtbase;
+  ++ lib.optional qt5UI qtbase
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    iconv
+    iconv.dev
+  ];
 
   strictDeps = true;
 
