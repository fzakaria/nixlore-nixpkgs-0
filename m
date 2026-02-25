From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: remove outdated meta.broken check for pkgsStatic and brotliSupport
Date: Wed, 25 Feb 2026 19:12:20 +0000
Message-ID: <494123.patch.cf684720d94d@nixpkgs.nixlore.dev>
In-Reply-To: <494123@nixpkgs.nixlore.dev>
References: <494123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494123/commits/cf684720d94d45f4c027e1f05b99caf0e18aa089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer accurate. pkgsStatic.curl does build when linked against brotli
and `curl --compressed -v "https://httpbin.org/brotli"` succeeds. Advertised
headers include:

* [HTTP/2] [1] [accept-encoding: deflate, gzip, br, zstd]

(cherry picked from commit 1f6c54c20f8c4c6692fd6ef5c82dc9647415422e)
---
 pkgs/by-name/cu/curlMinimal/package.nix |  4 ++--
 pkgs/top-level/all-packages.nix         | 18 +++++++-----------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 48cd59798c61..8e406e0190f6 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -285,8 +285,8 @@ stdenv.mkDerivation (finalAttrs: {
       Scrumplex
     ];
     platforms = lib.platforms.all;
-    # Fails to link against static brotli or gss
-    broken = stdenv.hostPlatform.isStatic && (brotliSupport || gssSupport);
+    # Fails to link against static gss
+    broken = stdenv.hostPlatform.isStatic && gssSupport;
     pkgConfigModules = [ "libcurl" ];
     mainProgram = "curl";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdc704d1099e..4ccdb9b0ca7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2524,17 +2524,13 @@ with pkgs;
     websocketSupport = true;
   };
 
-  curl = curlMinimal.override (
-    {
-      idnSupport = true;
-      pslSupport = true;
-      zstdSupport = true;
-      http3Support = true;
-    }
-    // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
-      brotliSupport = true;
-    }
-  );
+  curl = curlMinimal.override {
+    idnSupport = true;
+    pslSupport = true;
+    zstdSupport = true;
+    http3Support = true;
+    brotliSupport = true;
+  };
 
   curlWithGnuTls = curl.override {
     gnutlsSupport = true;
