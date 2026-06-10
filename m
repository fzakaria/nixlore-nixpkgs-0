From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nemo-fileroller: 6.6.0 -> 6.7.0
Date: Wed, 10 Jun 2026 19:53:10 +0000
Message-ID: <530499.patch.c1746aef7c02@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/c1746aef7c02a101f0e249b1fd6f98f83f1b3bbc
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linuxmint/nemo-extensions 6.7.0-unstable tag carries the nemo-fileroller 6.7.0 release.

The shared source hash now points at that tag.

GNOMELOCALEDIR is now substituted in meson.build because 6.7.0 no longer has that token in src/nemo-fileroller.c.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo-fileroller/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-fileroller/package.nix b/pkgs/by-name/ne/nemo-fileroller/package.nix
index b180c9a36cf3..ec9d5824bf7d 100644
--- a/pkgs/by-name/ne/nemo-fileroller/package.nix
+++ b/pkgs/by-name/ne/nemo-fileroller/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-fileroller";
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
 
   sourceRoot = "${finalAttrs.src.name}/nemo-fileroller";
@@ -39,8 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/nemo-fileroller.c \
-      --replace "file-roller" "${lib.getExe file-roller}" \
-      --replace "GNOMELOCALEDIR" "${cinnamon-translations}/share/locale"
+      --replace-fail "file-roller" "${lib.getExe file-roller}"
+
+    substituteInPlace meson.build \
+      --replace-fail "config.set_quoted('GNOMELOCALEDIR', get_option('prefix')/get_option('datadir')/'locale')" \
+        "config.set_quoted('GNOMELOCALEDIR', '${cinnamon-translations}/share/locale')"
   '';
 
   env.PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
