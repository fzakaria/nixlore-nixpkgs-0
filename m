From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] stag: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:23 +0000
Message-ID: <529310.patch.da61b3ddf3f2@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/da61b3ddf3f2be83b674d52d3e18e1354cef8ed9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stag/default.nix | 52 -------------------------
 pkgs/by-name/st/stag/package.nix        | 52 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 52 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/misc/stag/default.nix
 create mode 100644 pkgs/by-name/st/stag/package.nix

diff --git a/pkgs/applications/misc/stag/default.nix b/pkgs/applications/misc/stag/default.nix
deleted file mode 100644
index f5507ba47824..000000000000
--- a/pkgs/applications/misc/stag/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curses,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "stag";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "seenaburns";
-    repo = "stag";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-O3iHTsaFs1l9sQV7hOoh4F+w3t28JCNlwT33zBmUP/s=";
-  };
-
-  patches = [
-    # fix compilation on aarch64 https://github.com/seenaburns/stag/pull/19
-    (fetchpatch {
-      url = "https://github.com/seenaburns/stag/commit/0a5a8533d0027b2ee38d109adb0cb7d65d171497.diff";
-      hash = "sha256-fqcsStduL3qfsp5wLJ0GLfEz0JRnOqsvpXB4gdWwVzg=";
-    })
-    # fix compilation on darwin, add explicit void parameter https://github.com/seenaburns/stag/pull/22
-    (fetchpatch {
-      url = "https://github.com/seenaburns/stag/commit/bf831b0fa47fdc3654a659c1bc12b584c5bad18c.patch";
-      hash = "sha256-C7S+phw2K26EUweKLDVZey/bUeYcTohdGcf7wixYIdM=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile --replace-fail \
-      ' -Werror ' ' '
-  '';
-
-  buildInputs = [ curses ];
-
-  installPhase = ''
-    make install PREFIX=$out
-  '';
-
-  meta = {
-    homepage = "https://github.com/seenaburns/stag";
-    description = "Terminal streaming bar graph passed through stdin";
-    license = lib.licenses.bsdOriginal;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-    platforms = lib.platforms.unix;
-    mainProgram = "stag";
-  };
-})
diff --git a/pkgs/by-name/st/stag/package.nix b/pkgs/by-name/st/stag/package.nix
new file mode 100644
index 000000000000..51f6f6a05ba1
--- /dev/null
+++ b/pkgs/by-name/st/stag/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stag";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "seenaburns";
+    repo = "stag";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-O3iHTsaFs1l9sQV7hOoh4F+w3t28JCNlwT33zBmUP/s=";
+  };
+
+  patches = [
+    # fix compilation on aarch64 https://github.com/seenaburns/stag/pull/19
+    (fetchpatch {
+      url = "https://github.com/seenaburns/stag/commit/0a5a8533d0027b2ee38d109adb0cb7d65d171497.diff";
+      hash = "sha256-fqcsStduL3qfsp5wLJ0GLfEz0JRnOqsvpXB4gdWwVzg=";
+    })
+    # fix compilation on darwin, add explicit void parameter https://github.com/seenaburns/stag/pull/22
+    (fetchpatch {
+      url = "https://github.com/seenaburns/stag/commit/bf831b0fa47fdc3654a659c1bc12b584c5bad18c.patch";
+      hash = "sha256-C7S+phw2K26EUweKLDVZey/bUeYcTohdGcf7wixYIdM=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail \
+      ' -Werror ' ' '
+  '';
+
+  buildInputs = [ ncurses ];
+
+  installPhase = ''
+    make install PREFIX=$out
+  '';
+
+  meta = {
+    homepage = "https://github.com/seenaburns/stag";
+    description = "Terminal streaming bar graph passed through stdin";
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    platforms = lib.platforms.unix;
+    mainProgram = "stag";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82fc3ac9432e..3af475c45471 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9677,10 +9677,6 @@ with pkgs;
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
 
-  stag = callPackage ../applications/misc/stag {
-    curses = ncurses;
-  };
-
   sweethome3d = recurseIntoAttrs (
     (callPackage ../applications/misc/sweethome3d { })
     // (callPackage ../applications/misc/sweethome3d/editors.nix {
