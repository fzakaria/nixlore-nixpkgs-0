From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bogofilter: split into bogofilter-db and bogofilter-sqlite
Date: Tue, 03 Feb 2026 21:36:46 +0000
Message-ID: <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
In-Reply-To: <486691@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691/commits/c1a2de4bdd0f240cb25a6bca2aa8e1d25b28f1f7
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the `bogofilter` package into `bogofilter-db` and
`bogofilter-sqlite`, aliasing `bogofilter` to `bogofilter-db`. Users may
also build with any of the supported databases (`kyotocabinet`, `lmdb`,
`sqlite`, or `db`) by passing their preferred database as an override.

The next release (1.3.0) will switch to the sqlite backend by default so
splitting now:

1. Gives users a chance to upgrade at their leisure before the default
switches.
2. Gives users a way to explicitly stick with Berkeley DB (by switching
to `bogofilter-db`.
---
 pkgs/by-name/bo/bogofilter/package.nix | 20 +++++++++++++++++---
 pkgs/top-level/all-packages.nix        |  3 +++
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
index 10dab955a27a..e81a232154f3 100644
--- a/pkgs/by-name/bo/bogofilter/package.nix
+++ b/pkgs/by-name/bo/bogofilter/package.nix
@@ -7,10 +7,14 @@
   makeWrapper,
   pax,
   perl,
+  database ? db,
 }:
 
+let
+  dbName = lib.getName database;
+in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "bogofilter";
+  pname = "bogofilter-${dbName}";
   version = "1.2.5";
 
   src = fetchurl {
@@ -22,14 +26,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     flex
-    db
-    perl # required by bogoupgrade
+    database
+  ]
+  ++ lib.optional (dbName == "db") perl; # required by bogoupgrade
+
+  configureFlags = [
+    "--with-database=${dbName}"
   ];
 
   doCheck = false; # needs "y" tool
 
   postInstall = ''
     wrapProgram "$out/bin/bf_tar" --prefix PATH : "${lib.makeBinPath [ pax ]}"
+  ''
+  # Only supports upgrading through various db versions, not useful for
+  # other database types.
+  + lib.optionalString (dbName != "db") ''
+    rm "$out/bin/bogoupgrade"
   '';
 
   meta = {
@@ -42,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       filter.
     '';
     license = lib.licenses.gpl2Plus;
+    mainProgram = "bogofilter";
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f31cf6131caa..a612ca5b58a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1590,6 +1590,9 @@ with pkgs;
 
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
+  bogofilter-sqlite = bogofilter.override { database = sqlite; };
+  bogofilter-db = bogofilter.override { database = db; };
+
   boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
 
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
