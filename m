From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/59] octavePackages.io: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:49 +0000
Message-ID: <508480.patch.277502264beb@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/277502264beb4319b5fcf7564b8cfc14cac68d47
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/io/io/package.nix  | 38 +++++++++++++++++++
 .../development/octave-modules/io/default.nix | 34 -----------------
 pkgs/top-level/octave-packages.nix            |  4 --
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/io/io/package.nix
 delete mode 100644 pkgs/development/octave-modules/io/default.nix

diff --git a/pkgs/development/octave-modules/by-name/io/io/package.nix b/pkgs/development/octave-modules/by-name/io/io/package.nix
new file mode 100644
index 000000000000..909851cb4220
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/io/io/package.nix
@@ -0,0 +1,38 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  octave,
+  jdk,
+  unzip,
+}:
+
+let
+  inherit (octave) enableJava;
+in
+
+buildOctavePackage rec {
+  pname = "io";
+  version = "2.7.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-G49gAZ/lzir1YwEAPjBGRjNJ3VMxI+iXnsS0yev8f2s=";
+  };
+
+  buildInputs = lib.optional enableJava jdk;
+
+  propagatedBuildInputs = [
+    unzip
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/io/";
+    license = with lib.licenses; [
+      gpl3Plus
+      bsd2
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Input/Output in external formats";
+  };
+}
diff --git a/pkgs/development/octave-modules/io/default.nix b/pkgs/development/octave-modules/io/default.nix
deleted file mode 100644
index ca3b8b642a61..000000000000
--- a/pkgs/development/octave-modules/io/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  enableJava,
-  jdk,
-  unzip,
-}:
-
-buildOctavePackage rec {
-  pname = "io";
-  version = "2.7.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-G49gAZ/lzir1YwEAPjBGRjNJ3VMxI+iXnsS0yev8f2s=";
-  };
-
-  buildInputs = lib.optional enableJava jdk;
-
-  propagatedBuildInputs = [
-    unzip
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/io/";
-    license = with lib.licenses; [
-      gpl3Plus
-      bsd2
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Input/Output in external formats";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b46cc7388a82..15d09058c5fa 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,10 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      io = callPackage ../development/octave-modules/io {
-        inherit (octave) enableJava;
-      };
-
       interval = callPackage ../development/octave-modules/interval { };
 
       linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
