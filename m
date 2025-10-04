From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qiv: 2.3.3 -> 3.0.2
Date: Sat, 04 Oct 2025 01:21:47 +0000
Message-ID: <448395.patch.ff62c64d7c99@nixpkgs.nixlore.dev>
In-Reply-To: <448395@nixpkgs.nixlore.dev>
References: <448395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448395/commits/ff62c64d7c992d20ce2c548108579eae77777e90
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qiv/default.nix | 19 ++++++++++---------
 pkgs/top-level/all-packages.nix            |  4 +---
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/qiv/default.nix b/pkgs/applications/graphics/qiv/default.nix
index 311ed40220f3..2f0d4d99d131 100644
--- a/pkgs/applications/graphics/qiv/default.nix
+++ b/pkgs/applications/graphics/qiv/default.nix
@@ -1,28 +1,29 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitea,
   pkg-config,
-  gtk2,
-  imlib2,
+  gtk3,
   file,
   lcms2,
   libexif,
 }:
 
 stdenv.mkDerivation (rec {
-  version = "2.3.3";
   pname = "qiv";
+  version = "3.0.2";
 
-  src = fetchurl {
-    url = "https://spiegl.de/qiv/download/${pname}-${version}.tgz";
-    sha256 = "sha256-7whf/eLUiwWzZlk55a4eNZ06OBAI+4J2hPfW/UxTNwQ=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ciberandy";
+    repo = "qiv";
+    tag = "v${version}";
+    hash = "sha256-U++ZyJ0cVa5x/1Me7Em1W33jAYe3Q/TfMZgPj71ZaFA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    gtk2
-    imlib2
+    gtk3
     file
     lcms2
     libexif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c5a33b35044..a43dbe9fd434 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12418,9 +12418,7 @@ with pkgs;
 
   pothos = libsForQt5.callPackage ../applications/radio/pothos { };
 
-  qiv = callPackage ../applications/graphics/qiv {
-    imlib2 = imlib2Full;
-  };
+  qiv = callPackage ../applications/graphics/qiv { };
 
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
