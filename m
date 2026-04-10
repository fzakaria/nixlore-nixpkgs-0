From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/59] octavePackages.arduino: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:25 +0000
Message-ID: <508480.patch.6439f7bd8256@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/6439f7bd82566d958bded81b039ad0ead82162b2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/arduino/default.nix        | 43 -------------------
 .../by-name/ar/arduino/package.nix            | 43 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  4 --
 3 files changed, 43 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/octave-modules/arduino/default.nix
 create mode 100644 pkgs/development/octave-modules/by-name/ar/arduino/package.nix

diff --git a/pkgs/development/octave-modules/arduino/default.nix b/pkgs/development/octave-modules/arduino/default.nix
deleted file mode 100644
index 6c10becb439f..000000000000
--- a/pkgs/development/octave-modules/arduino/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  instrument-control,
-  arduino-core-unwrapped,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "arduino";
-  version = "0.12.3";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-arduino";
-    tag = "release-${version}";
-    sha256 = "sha256-gYoYXJwkuoI1S2SdOu6qpemlSjgAAx7N5LYwJq9ZrU8=";
-  };
-
-  requiredOctavePackages = [
-    instrument-control
-  ];
-
-  propagatedBuildInputs = [
-    arduino-core-unwrapped
-  ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "release-(.*)"
-    ];
-  };
-
-  meta = {
-    name = "Octave Arduino Toolkit";
-    homepage = "https://gnu-octave.github.io/packages/arduino/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Basic Octave implementation of the matlab arduino extension, allowing communication to a programmed arduino board to control its hardware";
-  };
-}
diff --git a/pkgs/development/octave-modules/by-name/ar/arduino/package.nix b/pkgs/development/octave-modules/by-name/ar/arduino/package.nix
new file mode 100644
index 000000000000..6c10becb439f
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ar/arduino/package.nix
@@ -0,0 +1,43 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  instrument-control,
+  arduino-core-unwrapped,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "arduino";
+  version = "0.12.3";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-arduino";
+    tag = "release-${version}";
+    sha256 = "sha256-gYoYXJwkuoI1S2SdOu6qpemlSjgAAx7N5LYwJq9ZrU8=";
+  };
+
+  requiredOctavePackages = [
+    instrument-control
+  ];
+
+  propagatedBuildInputs = [
+    arduino-core-unwrapped
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
+
+  meta = {
+    name = "Octave Arduino Toolkit";
+    homepage = "https://gnu-octave.github.io/packages/arduino/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Basic Octave implementation of the matlab arduino extension, allowing communication to a programmed arduino board to control its hardware";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 4434efac79d3..59cef6bc9088 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,10 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      arduino = callPackage ../development/octave-modules/arduino {
-        inherit (pkgs) arduino-core-unwrapped;
-      };
-
       bsltl = callPackage ../development/octave-modules/bsltl { };
 
       cgi = callPackage ../development/octave-modules/cgi { };
