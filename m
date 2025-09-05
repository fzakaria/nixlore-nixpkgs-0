From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-hoot: 0.6.0 -> 0.6.1
Date: Fri, 05 Sep 2025 09:29:10 +0000
Message-ID: <440371.patch.7ba39e3c0058@nixpkgs.nixlore.dev>
In-Reply-To: <440371@nixpkgs.nixlore.dev>
References: <440371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440371/commits/7ba39e3c0058b3bb4412f2081d89c5f86a8fb636
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hoot/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index 76213c206727..395582e38218 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -1,22 +1,24 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitea,
   autoreconfHook,
   guile,
   pkg-config,
   texinfo,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-hoot";
-  version = "0.6.0";
+  version = "0.6.1";
 
-  src = fetchFromGitLab {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "spritely";
-    repo = "guile-hoot";
-    rev = "v${version}";
-    hash = "sha256-xPU4uLyh3gd2ubyGednCqB3uzKrabhXQhs6vBc8z0ps=";
+    repo = "hoot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y3UWKSjJQnYh+06p+Oi0Fa0ul2T8QWemgNm9A0su5WQ=";
   };
 
   nativeBuildInputs = [
@@ -32,16 +34,13 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
-  configureFlags = [
-    "--with-guile-site-dir=$(out)/${guile.siteDir}"
-    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Scheme to WebAssembly compiler backend for GNU Guile and a general purpose WASM toolchain";
-    homepage = "https://gitlab.com/spritely/guile-hoot";
+    homepage = "https://codeberg.org/spritely/hoot";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jinser ];
     platforms = lib.platforms.unix;
   };
-}
+})
