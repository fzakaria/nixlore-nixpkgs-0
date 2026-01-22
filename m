From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] diod: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:54 +0000
Message-ID: <482587.patch.0ba4ce499384@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/0ba4ce499384e5488ff2107816d6f0fbab805d5f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/di/diod/package.nix | 55 ++++++++++++++++++++++++++++++++
 pkgs/servers/diod/default.nix    | 53 ------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/di/diod/package.nix
 delete mode 100644 pkgs/servers/diod/default.nix

diff --git a/pkgs/by-name/di/diod/package.nix b/pkgs/by-name/di/diod/package.nix
new file mode 100644
index 000000000000..bbc3c89e6e1d
--- /dev/null
+++ b/pkgs/by-name/di/diod/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  munge,
+  lua5_1,
+  libcap,
+  perl,
+  ncurses,
+}:
+let
+  lua = lua5_1;
+in
+stdenv.mkDerivation rec {
+  pname = "diod";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "chaos";
+    repo = "diod";
+    tag = "v${version}";
+    hash = "sha256-Fz+qvgw5ipyAcZlWBGkmSHuGrZ95i5OorLN3dkdsYKU=";
+  };
+
+  postPatch = ''
+    sed -i configure.ac -e '/git describe/c ${version})'
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    munge
+    lua
+    libcap
+    perl
+    ncurses
+  ];
+
+  configureFlags = [
+    "--with-systemdsystemunitdir=$(out)/lib/systemd/system/"
+    "--sysconfdir=/etc"
+  ];
+
+  meta = {
+    description = "I/O forwarding server that implements a variant of the 9P protocol";
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/servers/diod/default.nix b/pkgs/servers/diod/default.nix
deleted file mode 100644
index 32c9af05dd7b..000000000000
--- a/pkgs/servers/diod/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  munge,
-  lua,
-  libcap,
-  perl,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "diod";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "chaos";
-    repo = "diod";
-    tag = "v${version}";
-    hash = "sha256-Fz+qvgw5ipyAcZlWBGkmSHuGrZ95i5OorLN3dkdsYKU=";
-  };
-
-  postPatch = ''
-    sed -i configure.ac -e '/git describe/c ${version})'
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    munge
-    lua
-    libcap
-    perl
-    ncurses
-  ];
-
-  configureFlags = [
-    "--with-systemdsystemunitdir=$(out)/lib/systemd/system/"
-    "--sysconfdir=/etc"
-  ];
-
-  meta = {
-    description = "I/O forwarding server that implements a variant of the 9P protocol";
-    maintainers = with lib.maintainers; [ rnhmjoj ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a9c2d369631..3dafa553e1c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8584,8 +8584,6 @@ with pkgs;
 
   dictDBCollector = callPackage ../servers/dict/dictd-db-collector.nix { };
 
-  diod = callPackage ../servers/diod { lua = lua5_1; };
-
   dodgy = with python3Packages; toPythonApplication dodgy;
 
   prosody = callPackage ../servers/xmpp/prosody {
