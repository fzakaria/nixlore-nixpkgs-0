From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: 0.26 -> 1.0
Date: Fri, 30 Jan 2026 05:31:27 +0000
Message-ID: <485233.patch.e074c87f1263@nixpkgs.nixlore.dev>
In-Reply-To: <485233@nixpkgs.nixlore.dev>
References: <485233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485233/commits/e074c87f12633af32ef3f0dc84494fac495fc118
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index f45c206c96f2..2648d820ebac 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gettext";
-  version = "0.26";
+  version = "1.0";
 
   src = fetchurl {
     url = "mirror://gnu/gettext/${pname}-${version}.tar.gz";
-    hash = "sha256-Oaz0sDcemxELYABVYqrOWzYx/tmxu57Mz8f1bli7HX8=";
+    hash = "sha256-hdmbecmBpASHTALgNCF2z3XHaY4rUf5BAxz2Um2XTxo=";
   };
   patches = [
     ./absolute-paths.diff
@@ -54,13 +54,13 @@ stdenv.mkDerivation rec {
     # Fixing this requires replacing all the older copies of the problematic file with a new one.
     #
     # This is ugly, but it avoids requiring workarounds in every package using gettext and autoreconfPhase.
-    declare -a oldFiles=($(tar tf gettext-tools/misc/archive.dir.tar | grep '^gettext-0\.[19].*/extern-inline.m4'))
+    declare -a oldFiles=($(tar tf gettext-tools/autotools/archive.dir.tar | grep '^gettext-0\.[19].*/extern-inline.m4'))
     oldFilesDir=$(mktemp -d)
     for oldFile in "''${oldFiles[@]}"; do
       mkdir -p "$oldFilesDir/$(dirname "$oldFile")"
       cp -a gettext-tools/gnulib-m4/extern-inline.m4 "$oldFilesDir/$oldFile"
     done
-    tar uf gettext-tools/misc/archive.dir.tar --owner=0 --group=0 --numeric-owner -C "$oldFilesDir" "''${oldFiles[@]}"
+    tar uf gettext-tools/autotools/archive.dir.tar --owner=0 --group=0 --numeric-owner -C "$oldFilesDir" "''${oldFiles[@]}"
 
     substituteAllInPlace gettext-runtime/src/gettext.sh.in
     substituteInPlace gettext-tools/projects/KDE/trigger --replace "/bin/pwd" pwd
