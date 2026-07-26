From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eiskaltdcpp: pcre-cpp -> pcre2
Date: Sun, 26 Jul 2026 11:08:28 +0000
Message-ID: <545913.patch.8f903c61edb2@nixpkgs.nixlore.dev>
In-Reply-To: <545913@nixpkgs.nixlore.dev>
References: <545913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545913/commits/8f903c61edb2aa4acbe712a9f0bad05edd9ff069
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eiskaltdcpp/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
index 66e7768485df..5c1e2612fb79 100644
--- a/pkgs/by-name/ei/eiskaltdcpp/package.nix
+++ b/pkgs/by-name/ei/eiskaltdcpp/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libsForQt5,
   libiconv,
-  pcre-cpp,
+  pcre2,
   libidn,
   lua5,
   miniupnpc,
@@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/eiskaltdcpp/eiskaltdcpp/commit/5ab5e1137a46864b6ecd1ca302756da8b833f754.patch?full_index=1";
       hash = "sha256-GIdcIHKXNSbHxbiMGRPgfq2w/zNSfR/FhyyXayFWfg8=";
     })
+    (fetchpatch2 {
+      url = "https://github.com/eiskaltdcpp/eiskaltdcpp/commit/39f27cdbaefb3d0c18e6d33f340ef31c9061dc84.patch?full_index=1";
+      hash = "sha256-yxIdJSPtn3HDS5kXqpVLkDavUBhpdywm+X4M7B9g6Vo=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -48,7 +52,7 @@ stdenv.mkDerivation rec {
     libsForQt5.qtscript
     bzip2
     libx11
-    pcre-cpp
+    pcre2
     libidn
     lua5
     miniupnpc
