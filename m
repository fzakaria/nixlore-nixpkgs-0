From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/59] octavePackages.datatypes: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:33 +0000
Message-ID: <508480.patch.18cfb3211d4e@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/18cfb3211d4edef69684e504d531b435d68957b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/da/datatypes/package.nix          | 27 +++++++++++++++++++
 .../octave-modules/datatypes/default.nix      | 27 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/da/datatypes/package.nix
 delete mode 100644 pkgs/development/octave-modules/datatypes/default.nix

diff --git a/pkgs/development/octave-modules/by-name/da/datatypes/package.nix b/pkgs/development/octave-modules/by-name/da/datatypes/package.nix
new file mode 100644
index 000000000000..59ad7b8388b0
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/da/datatypes/package.nix
@@ -0,0 +1,27 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "datatypes";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "pr0m1th3as";
+    repo = "datatypes";
+    tag = "release-${version}";
+    sha256 = "sha256-WyuL1xDRw4QPouJbJ8op8mh2fLOBfPLUnp4syKmyYLE=";
+  };
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/datatypes/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Extra data types for GNU Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/datatypes/default.nix b/pkgs/development/octave-modules/datatypes/default.nix
deleted file mode 100644
index 59ad7b8388b0..000000000000
--- a/pkgs/development/octave-modules/datatypes/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "datatypes";
-  version = "1.2.3";
-
-  src = fetchFromGitHub {
-    owner = "pr0m1th3as";
-    repo = "datatypes";
-    tag = "release-${version}";
-    sha256 = "sha256-WyuL1xDRw4QPouJbJ8op8mh2fLOBfPLUnp4syKmyYLE=";
-  };
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/datatypes/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Extra data types for GNU Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 5df6cc306bda..7b0538d2060f 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      datatypes = callPackage ../development/octave-modules/datatypes { };
-
       dicom = callPackage ../development/octave-modules/dicom { };
 
       divand = callPackage ../development/octave-modules/divand { };
