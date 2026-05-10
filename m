From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmoneta: 0.19.1 -> 0.21.0
Date: Sun, 10 May 2026 20:41:39 +0000
Message-ID: <518839.patch.016bf0a32cd0@nixpkgs.nixlore.dev>
In-Reply-To: <518839@nixpkgs.nixlore.dev>
References: <518839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518839/commits/016bf0a32cd00ddd9ad23c160f58f920d61f6347
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgmoneta/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgmoneta/package.nix b/pkgs/by-name/pg/pgmoneta/package.nix
index 631743cd187c..30e55c476711 100644
--- a/pkgs/by-name/pg/pgmoneta/package.nix
+++ b/pkgs/by-name/pg/pgmoneta/package.nix
@@ -11,8 +11,11 @@
   libev,
   libgccjit,
   libssh,
+  libyaml,
   lz4,
+  ncurses,
   openssl,
+  pkg-config,
   systemd,
   zlib,
   zstd,
@@ -20,18 +23,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgmoneta";
-  version = "0.19.1";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "pgmoneta";
     repo = "pgmoneta";
     rev = finalAttrs.version;
-    hash = "sha256-qsKjUFCuxKSc7klB/S2N3TG+jqnS4NW0RZC6e9JQXtA=";
+    hash = "sha256-55oXnyNLwhtT3s4qTEh24N08vf0zhNUDVoxrUiYkVZc=";
   };
 
   nativeBuildInputs = [
     cmake
     docutils # for rst2man
+    pkg-config
   ];
 
   buildInputs = [
@@ -42,7 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     libev
     libgccjit
     libssh
+    libyaml
     lz4
+    ncurses
     openssl
     systemd
     zlib
