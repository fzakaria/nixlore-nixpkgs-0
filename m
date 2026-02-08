From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgdsii: rename from libGDSII
Date: Sun, 08 Feb 2026 21:05:51 +0000
Message-ID: <488482.patch.cdf20dfa113e@nixpkgs.nixlore.dev>
In-Reply-To: <488482@nixpkgs.nixlore.dev>
References: <488482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488482/commits/cdf20dfa113e966317d0c9fb5c63237c40adcc71
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/li/libGDSII/package.nix          | 37 -------------------
 pkgs/by-name/li/libgdsii/package.nix          | 37 +++++++++++++++++++
 .../python-modules/meep/default.nix           |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 40 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/li/libGDSII/package.nix
 create mode 100644 pkgs/by-name/li/libgdsii/package.nix

diff --git a/pkgs/by-name/li/libGDSII/package.nix b/pkgs/by-name/li/libGDSII/package.nix
deleted file mode 100644
index 8b66a95d3a23..000000000000
--- a/pkgs/by-name/li/libGDSII/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libGDSII";
-  version = "0.21";
-
-  src = fetchFromGitHub {
-    owner = "HomerReid";
-    repo = "libGDSII";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-EXEt7l69etcBdDdEDlD1ODOdhTBZCVjgY1jhRUDd/W0=";
-  };
-
-  # File is missing in the repo but automake requires it
-  postPatch = ''
-    touch ChangeLog
-  '';
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  meta = {
-    description = "Library and command-line utility for reading GDSII geometry files";
-    mainProgram = "GDSIIConvert";
-    homepage = "https://github.com/HomerReid/libGDSII";
-    license = [ lib.licenses.gpl2Only ];
-    maintainers = with lib.maintainers; [
-      sheepforce
-      markuskowa
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/li/libgdsii/package.nix b/pkgs/by-name/li/libgdsii/package.nix
new file mode 100644
index 000000000000..d7c011932808
--- /dev/null
+++ b/pkgs/by-name/li/libgdsii/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libgdsii";
+  version = "0.21";
+
+  src = fetchFromGitHub {
+    owner = "HomerReid";
+    repo = "libGDSII";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-EXEt7l69etcBdDdEDlD1ODOdhTBZCVjgY1jhRUDd/W0=";
+  };
+
+  # File is missing in the repo but automake requires it
+  postPatch = ''
+    touch ChangeLog
+  '';
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = {
+    description = "Library and command-line utility for reading GDSII geometry files";
+    mainProgram = "GDSIIConvert";
+    homepage = "https://github.com/HomerReid/libGDSII";
+    license = [ lib.licenses.gpl2Only ];
+    maintainers = with lib.maintainers; [
+      sheepforce
+      markuskowa
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index a49a7bce19ca..fe4a2e3a1315 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -17,7 +17,7 @@
   gsl,
   harminv,
   libctl,
-  libGDSII,
+  libgdsii,
   guile,
   mpb,
   python,
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     hdf5-mpi
     harminv
     libctl
-    libGDSII
+    libgdsii
     guile
     gsl
     mpb
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..49d76cbd38f6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -979,6 +979,7 @@ mapAliases {
   libFS = libfs; # Added 2026-02-04
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
+  libGDSII = libgdsii; # Added 2026-02-08
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
