From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/59] octavePackages.instrument-control: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:48 +0000
Message-ID: <508480.patch.5e5d5e76c85a@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/5e5d5e76c85a9a5a6f5e87e6a1eafd926dc2ba55
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/in/instrument-control/package.nix | 32 +++++++++++++++++++
 .../instrument-control/default.nix            | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/in/instrument-control/package.nix
 delete mode 100644 pkgs/development/octave-modules/instrument-control/default.nix

diff --git a/pkgs/development/octave-modules/by-name/in/instrument-control/package.nix b/pkgs/development/octave-modules/by-name/in/instrument-control/package.nix
new file mode 100644
index 000000000000..907c8e6b771a
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/in/instrument-control/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "instrument-control";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "instrument-control";
+    tag = "release-${version}";
+    sha256 = "sha256-eXlH7BFRh4Vq/2LiBsmTvZNhXm4IbeCHK+OsKMQI0tY=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/instrument-control/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Low level I/O functions for serial, i2c, spi, parallel, tcp, gpib, vxi11, udp and usbtmc interfaces";
+  };
+}
diff --git a/pkgs/development/octave-modules/instrument-control/default.nix b/pkgs/development/octave-modules/instrument-control/default.nix
deleted file mode 100644
index 907c8e6b771a..000000000000
--- a/pkgs/development/octave-modules/instrument-control/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "instrument-control";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "instrument-control";
-    tag = "release-${version}";
-    sha256 = "sha256-eXlH7BFRh4Vq/2LiBsmTvZNhXm4IbeCHK+OsKMQI0tY=";
-  };
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "release-(.*)"
-    ];
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/instrument-control/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Low level I/O functions for serial, i2c, spi, parallel, tcp, gpib, vxi11, udp and usbtmc interfaces";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index dce267c378ed..b46cc7388a82 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      instrument-control = callPackage ../development/octave-modules/instrument-control { };
-
       io = callPackage ../development/octave-modules/io {
         inherit (octave) enableJava;
       };
