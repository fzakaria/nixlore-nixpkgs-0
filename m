From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _2bwm: migrate to by-name
Date: Thu, 02 Jul 2026 13:57:25 +0000
Message-ID: <537812.patch.908cb40c7ed9@nixpkgs.nixlore.dev>
In-Reply-To: <537812@nixpkgs.nixlore.dev>
References: <537812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537812/commits/908cb40c7ed9c18b94b8ad74d56c1e6475300138
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Pro 3.5
---
 .../window-managers/2bwm/default.nix          | 51 -------------------
 pkgs/by-name/_2/_2bwm/package.nix             | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/2bwm/default.nix
 create mode 100644 pkgs/by-name/_2/_2bwm/package.nix

diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
deleted file mode 100644
index 40d3c6aa013a..000000000000
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  config,
-  libxcb,
-  libxcb-keysyms,
-  libxcb-wm,
-  libx11,
-  libxcb-util,
-  xcbutilxrm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.3";
-  pname = "2bwm";
-
-  src = fetchFromGitHub {
-    owner = "venam";
-    repo = "2bwm";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-p1GnSQbNNQ+eeriXQ8r1l7aEJpM2FurTy2RDJYJZkfc=";
-  };
-
-  # Allow users to set their own list of patches
-  patches = config."2bwm".patches or [ ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
-  buildInputs = [
-    libxcb
-    libxcb-keysyms
-    libxcb-wm
-    libx11
-    libxcb-util
-    xcbutilxrm
-  ];
-
-  installPhase = "make install DESTDIR=$out PREFIX=\"\"";
-
-  meta = {
-    homepage = "https://github.com/venam/2bwm";
-    description = "Fast floating WM written over the XCB library and derived from mcwm";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sternenseemann ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/_2/_2bwm/package.nix b/pkgs/by-name/_2/_2bwm/package.nix
new file mode 100644
index 000000000000..40d3c6aa013a
--- /dev/null
+++ b/pkgs/by-name/_2/_2bwm/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  config,
+  libxcb,
+  libxcb-keysyms,
+  libxcb-wm,
+  libx11,
+  libxcb-util,
+  xcbutilxrm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.3";
+  pname = "2bwm";
+
+  src = fetchFromGitHub {
+    owner = "venam";
+    repo = "2bwm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p1GnSQbNNQ+eeriXQ8r1l7aEJpM2FurTy2RDJYJZkfc=";
+  };
+
+  # Allow users to set their own list of patches
+  patches = config."2bwm".patches or [ ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+  buildInputs = [
+    libxcb
+    libxcb-keysyms
+    libxcb-wm
+    libx11
+    libxcb-util
+    xcbutilxrm
+  ];
+
+  installPhase = "make install DESTDIR=$out PREFIX=\"\"";
+
+  meta = {
+    homepage = "https://github.com/venam/2bwm";
+    description = "Fast floating WM written over the XCB library and derived from mcwm";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sternenseemann ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df0908f2dbac..a351b883b8a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8194,8 +8194,6 @@ with pkgs;
 
   ### APPLICATIONS
 
-  _2bwm = callPackage ../applications/window-managers/2bwm { };
-
   inherit (callPackage ../applications/office/activitywatch { })
     aw-qt
     aw-notify
