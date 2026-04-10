From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/59] octavePackages.sockets: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:11 +0000
Message-ID: <508480.patch.f8e731971310@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f8e731971310f55415cfdaf11db31ad16ca5358c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/sockets/package.nix            | 32 +++++++++++++++++++
 .../octave-modules/sockets/default.nix        | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/so/sockets/package.nix
 delete mode 100644 pkgs/development/octave-modules/sockets/default.nix

diff --git a/pkgs/development/octave-modules/by-name/so/sockets/package.nix b/pkgs/development/octave-modules/by-name/so/sockets/package.nix
new file mode 100644
index 000000000000..e9032bfebaa8
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/so/sockets/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "sockets";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-sockets";
+    tag = "release-${version}";
+    sha256 = "sha256-l5W/mLYVcTRYKLCzM8MQW7nad+Gq0fy2XKQmdH8GG/Y=";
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
+    homepage = "https://gnu-octave.github.io/packages/sockets/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Socket functions for networking from within octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/sockets/default.nix b/pkgs/development/octave-modules/sockets/default.nix
deleted file mode 100644
index e9032bfebaa8..000000000000
--- a/pkgs/development/octave-modules/sockets/default.nix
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
-  pname = "sockets";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-sockets";
-    tag = "release-${version}";
-    sha256 = "sha256-l5W/mLYVcTRYKLCzM8MQW7nad+Gq0fy2XKQmdH8GG/Y=";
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
-    homepage = "https://gnu-octave.github.io/packages/sockets/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Socket functions for networking from within octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index e26d54c6db5f..8ab0d069ecb7 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      sockets = callPackage ../development/octave-modules/sockets { };
-
       stk = callPackage ../development/octave-modules/stk { };
 
       splines = callPackage ../development/octave-modules/splines { };
