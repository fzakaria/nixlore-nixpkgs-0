From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nemo-python: 6.6.0 -> 6.7.0
Date: Wed, 10 Jun 2026 19:53:11 +0000
Message-ID: <530499.patch.08d1aefc3670@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/08d1aefc3670faad5e573d69f7ea41aa0d680acd
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linuxmint/nemo-extensions 6.7.0-unstable tag carries the nemo-python 6.7.0 release.

The shared source hash now points at that tag.

The existing libpython substitution now uses --replace-fail so future upstream drift fails during patching.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo-python/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-python/package.nix b/pkgs/by-name/ne/nemo-python/package.nix
index db9d9410fa53..814be40ee2a4 100644
--- a/pkgs/by-name/ne/nemo-python/package.nix
+++ b/pkgs/by-name/ne/nemo-python/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-python";
-  version = "6.6.0";
+  version = "6.7.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
-    rev = finalAttrs.version;
-    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+    rev = "${finalAttrs.version}-unstable";
+    hash = "sha256-msmy//e15B6lYLfsqqUhPAYt/PK+c4k6piY7pw4eqkI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-python";
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Tries to load libpython3.so via g_module_open ().
     substituteInPlace meson.build \
-      --replace "get_option('prefix'), get_option('libdir')" "'${python3}/lib'"
+      --replace-fail "get_option('prefix'), get_option('libdir')" "'${python3}/lib'"
   '';
 
   env.PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
