From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafetch: migrate to pkgs/by-name
Date: Mon, 19 Jan 2026 01:43:12 +0000
Message-ID: <481496.patch.942ea5cbf7e6@nixpkgs.nixlore.dev>
In-Reply-To: <481496@nixpkgs.nixlore.dev>
References: <481496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481496/commits/942ea5cbf7e61d9553f1f223b5f863414d99e13e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves yafetch to the by-name directory structure:

  pkgs/tools/misc/yafetch → pkgs/by-name/ya/yafetch

Changes included in this migration:

- switch from stdenv.mkDerivation to clangStdenv.mkDerivation
  (matching the previous override in all-packages.nix)
- adopt finalAttrs style
- convert sha256 to hash = "sha256-…"
- set repo = "yafetch" explicitly instead of using pname
- remove the old all-packages.nix entry
---
 pkgs/by-name/ya/yafetch/package.nix | 37 +++++++++++++++++++++++++++++
 pkgs/tools/misc/yafetch/default.nix | 37 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 ----
 3 files changed, 37 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ya/yafetch/package.nix
 delete mode 100644 pkgs/tools/misc/yafetch/default.nix

diff --git a/pkgs/by-name/ya/yafetch/package.nix b/pkgs/by-name/ya/yafetch/package.nix
new file mode 100644
index 000000000000..a52d9d0660cb
--- /dev/null
+++ b/pkgs/by-name/ya/yafetch/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "yafetch";
+  version = "unstable-2022-04-20";
+
+  src = fetchFromGitHub {
+    owner = "kira64xyz";
+    repo = "yafetch";
+    rev = "a118cfc13f0b475db7c266105c10138d838788b8";
+    hash = "sha256-bSJlerfbJG6h5dDwWQKHnVLH6DEuvuUyqaRuJ7jvOsA=";
+  };
+
+  # Use the provided NixOS logo automatically
+  prePatch = ''
+    substituteInPlace ./config.h --replace \
+      "#include \"ascii/gnu.h\"" "#include \"ascii/nixos.h\""
+
+    sed '1i#include <array>' -i config.h # gcc12
+  '';
+
+  # Fixes installation path
+  PREFIX = placeholder "out";
+
+  meta = {
+    homepage = "https://github.com/kira64xyz/yafetch";
+    description = "Yet another fetch clone written in C++";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ashley ];
+    platforms = lib.platforms.linux;
+    mainProgram = "yafetch";
+  };
+})
diff --git a/pkgs/tools/misc/yafetch/default.nix b/pkgs/tools/misc/yafetch/default.nix
deleted file mode 100644
index b9a453737bff..000000000000
--- a/pkgs/tools/misc/yafetch/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yafetch";
-  version = "unstable-2022-04-20";
-
-  src = fetchFromGitHub {
-    owner = "kira64xyz";
-    repo = pname;
-    rev = "a118cfc13f0b475db7c266105c10138d838788b8";
-    sha256 = "bSJlerfbJG6h5dDwWQKHnVLH6DEuvuUyqaRuJ7jvOsA=";
-  };
-
-  # Use the provided NixOS logo automatically
-  prePatch = ''
-    substituteInPlace ./config.h --replace \
-      "#include \"ascii/gnu.h\"" "#include \"ascii/nixos.h\""
-
-    sed '1i#include <array>' -i config.h # gcc12
-  '';
-
-  # Fixes installation path
-  PREFIX = placeholder "out";
-
-  meta = {
-    homepage = "https://github.com/kira64xyz/yafetch";
-    description = "Yet another fetch clone written in C++";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ashley ];
-    platforms = lib.platforms.linux;
-    mainProgram = "yafetch";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b43e5a3a73..d2c988e4f746 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1111,10 +1111,6 @@ with pkgs;
     wine = wineWowPackages.yabridge;
   };
 
-  yafetch = callPackage ../tools/misc/yafetch {
-    stdenv = clangStdenv;
-  };
-
   ### APPLICATIONS/VERSION-MANAGEMENT
 
   # The full-featured Git.
