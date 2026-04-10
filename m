From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/59] octavePackages.signal: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:10 +0000
Message-ID: <508480.patch.eae6acfa8485@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/eae6acfa84855bd0875bee907482c64488effa14
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/si/signal/package.nix             | 30 +++++++++++++++++++
 .../octave-modules/signal/default.nix         | 30 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/si/signal/package.nix
 delete mode 100644 pkgs/development/octave-modules/signal/default.nix

diff --git a/pkgs/development/octave-modules/by-name/si/signal/package.nix b/pkgs/development/octave-modules/by-name/si/signal/package.nix
new file mode 100644
index 000000000000..296278341448
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/si/signal/package.nix
@@ -0,0 +1,30 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  control,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "signal";
+  version = "1.4.7";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-signal";
+    tag = "${version}";
+    sha256 = "sha256-4E57x2hweO1TfpjBRRvsyQA/o83XJLrRKa5vqUA0t3s=";
+  };
+
+  requiredOctavePackages = [
+    control
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/signal/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Signal processing tools, including filtering, windowing and display functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/signal/default.nix b/pkgs/development/octave-modules/signal/default.nix
deleted file mode 100644
index 296278341448..000000000000
--- a/pkgs/development/octave-modules/signal/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  control,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "signal";
-  version = "1.4.7";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-signal";
-    tag = "${version}";
-    sha256 = "sha256-4E57x2hweO1TfpjBRRvsyQA/o83XJLrRKa5vqUA0t3s=";
-  };
-
-  requiredOctavePackages = [
-    control
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/signal/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Signal processing tools, including filtering, windowing and display functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 7dd74447b8bc..e26d54c6db5f 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      signal = callPackage ../development/octave-modules/signal { };
-
       sockets = callPackage ../development/octave-modules/sockets { };
 
       stk = callPackage ../development/octave-modules/stk { };
