From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fulcrum: reduce Qt dependencies
Date: Tue, 27 Oct 2026 14:13:12 +0000
Message-ID: <579670.patch.cff7e231aa18@nixpkgs.nixlore.dev>
In-Reply-To: <579670@nixpkgs.nixlore.dev>
References: <579670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579670/commits/cff7e231aa18af60c88688d08847bdcc7a77be71
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6 Astra)
---
 pkgs/by-name/fu/fulcrum/package.nix | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fulcrum/package.nix b/pkgs/by-name/fu/fulcrum/package.nix
index 41fea437fe0d..c85b81a7e2ec 100644
--- a/pkgs/by-name/fu/fulcrum/package.nix
+++ b/pkgs/by-name/fu/fulcrum/package.nix
@@ -11,6 +11,28 @@
   testers,
 }:
 
+let
+  # Fulcrum uses Qt Core and Network. Trim optional dependencies from its
+  # private Qt build to reduce the server's closure.
+  qtbase = libsForQt5.qtbase.override {
+    # Neither printing nor GTK integration is needed. GTK would also bring
+    # CUPS back in indirectly if only Qt's direct CUPS dependency were removed.
+    cups = null;
+    withGtk3 = false;
+
+    # Translations are built with Qt tools that use another Qt build with CUPS
+    # support, so disable them to keep CUPS out of the build dependencies too.
+    qttranslations = null;
+
+    # Fulcrum uses RocksDB, so it does not need Qt's MySQL or PostgreSQL drivers.
+    mysqlSupport = false;
+    libpq = null;
+  };
+
+  # qmake propagates qtbase.dev. Use the same Qt variant here so the build hook
+  # does not reintroduce the default Qt build and its dependencies.
+  qmake = libsForQt5.qmake.override { inherit qtbase; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fulcrum";
   version = "2.1.4";
@@ -24,17 +46,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    libsForQt5.qmake
+    qmake
   ];
 
   buildInputs = [
     python3
-    libsForQt5.qtbase
+    qtbase
     rocksdb_9_10
     zeromq
   ];
 
-  dontWrapQtApps = true; # no GUI
+  # This command-line server does not need a wrapper to locate Qt GUI plugins.
+  dontWrapQtApps = true;
 
   passthru = {
     updateScript = nix-update-script { };
