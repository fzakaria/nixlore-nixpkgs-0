From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libutp: move to by-name
Date: Tue, 07 Oct 2025 10:31:55 +0000
Message-ID: <449457.patch.7dd4833b77b2@nixpkgs.nixlore.dev>
In-Reply-To: <449457@nixpkgs.nixlore.dev>
References: <449457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449457/commits/7dd4833b77b2c26a73e5bc26a0c4da9b497696bf
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/libutp/3.4.nix             | 37 -------------------
 .../networking/p2p/libutp/default.nix         | 29 ---------------
 pkgs/by-name/li/libutp/package.nix            | 29 +++++++++++++++
 pkgs/by-name/li/libutp_3_4/package.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 66 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/libutp/3.4.nix
 delete mode 100644 pkgs/applications/networking/p2p/libutp/default.nix
 create mode 100644 pkgs/by-name/li/libutp/package.nix
 create mode 100644 pkgs/by-name/li/libutp_3_4/package.nix

diff --git a/pkgs/applications/networking/p2p/libutp/3.4.nix b/pkgs/applications/networking/p2p/libutp/3.4.nix
deleted file mode 100644
index 20d966402fb4..000000000000
--- a/pkgs/applications/networking/p2p/libutp/3.4.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "libutp";
-  version = "0-unstable-2024-11-16";
-
-  src = fetchFromGitHub {
-    # Use transmission fork from post-3.4-transmission branch
-    owner = "transmission";
-    repo = "libutp";
-    rev = "490874c44a2ecf914404b0a20e043c9755fff47b";
-    hash = "sha256-ArUOr392s/rIplthSmHYXnqhO6i1PkkGV1jmQPQL7Yg=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      branch = "post-3.4-transmission";
-    };
-  };
-
-  meta = with lib; {
-    description = "uTorrent Transport Protocol library";
-    mainProgram = "ucat";
-    homepage = "https://github.com/transmission/libutp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/networking/p2p/libutp/default.nix b/pkgs/applications/networking/p2p/libutp/default.nix
deleted file mode 100644
index 21d49ed832c3..000000000000
--- a/pkgs/applications/networking/p2p/libutp/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "libutp";
-  version = "unstable-2017-01-02";
-
-  src = fetchFromGitHub {
-    # Use transmission fork from post-3.3-transmission branch
-    owner = "transmission";
-    repo = "libutp";
-    rev = "fda9f4b3db97ccb243fcbed2ce280eb4135d705b";
-    sha256 = "CvuZLOBksIl/lS6LaqOIuzNvX3ihlIPjI3Eqwo7YJH0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "uTorrent Transport Protocol library";
-    homepage = "https://github.com/transmission/libutp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/li/libutp/package.nix b/pkgs/by-name/li/libutp/package.nix
new file mode 100644
index 000000000000..21d49ed832c3
--- /dev/null
+++ b/pkgs/by-name/li/libutp/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "libutp";
+  version = "unstable-2017-01-02";
+
+  src = fetchFromGitHub {
+    # Use transmission fork from post-3.3-transmission branch
+    owner = "transmission";
+    repo = "libutp";
+    rev = "fda9f4b3db97ccb243fcbed2ce280eb4135d705b";
+    sha256 = "CvuZLOBksIl/lS6LaqOIuzNvX3ihlIPjI3Eqwo7YJH0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "uTorrent Transport Protocol library";
+    homepage = "https://github.com/transmission/libutp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/libutp_3_4/package.nix b/pkgs/by-name/li/libutp_3_4/package.nix
new file mode 100644
index 000000000000..20d966402fb4
--- /dev/null
+++ b/pkgs/by-name/li/libutp_3_4/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "libutp";
+  version = "0-unstable-2024-11-16";
+
+  src = fetchFromGitHub {
+    # Use transmission fork from post-3.4-transmission branch
+    owner = "transmission";
+    repo = "libutp";
+    rev = "490874c44a2ecf914404b0a20e043c9755fff47b";
+    hash = "sha256-ArUOr392s/rIplthSmHYXnqhO6i1PkkGV1jmQPQL7Yg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      branch = "post-3.4-transmission";
+    };
+  };
+
+  meta = with lib; {
+    description = "uTorrent Transport Protocol library";
+    mainProgram = "ucat";
+    homepage = "https://github.com/transmission/libutp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..88dc04e3e8e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11795,9 +11795,6 @@ with pkgs;
     withFonts = true;
   };
 
-  libutp = callPackage ../applications/networking/p2p/libutp { };
-  libutp_3_4 = callPackage ../applications/networking/p2p/libutp/3.4.nix { };
-
   lmms = libsForQt5.callPackage ../applications/audio/lmms {
     lame = null;
     libsoundio = null;
