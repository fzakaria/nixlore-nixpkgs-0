From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-terminal: init at 0-unstable-2026-07-12
Date: Sun, 23 Aug 2026 07:47:58 +0000
Message-ID: <555659.patch.359bd9f8260c@nixpkgs.nixlore.dev>
In-Reply-To: <555659@nixpkgs.nixlore.dev>
References: <555659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555659/commits/359bd9f8260cccb045249913aa20735e95ea07ae
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gershwin-terminal/package.nix | 46 +++++++++++++++++++
 .../patches/TerminalViewGNU.patch             | 15 ++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ge/gershwin-terminal/package.nix
 create mode 100644 pkgs/by-name/ge/gershwin-terminal/patches/TerminalViewGNU.patch

diff --git a/pkgs/by-name/ge/gershwin-terminal/package.nix b/pkgs/by-name/ge/gershwin-terminal/package.nix
new file mode 100644
index 000000000000..a4de1356bb8c
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-terminal/package.nix
@@ -0,0 +1,46 @@
+{
+  clangStdenv,
+  fetchFromGitHub,
+  gnustep-back,
+  lib,
+  libx11,
+  wrapGNUstepAppsHook,
+}:
+
+clangStdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
+  pname = "gershwin-terminal";
+  version = "0-unstable-2026-07-12";
+
+  src = fetchFromGitHub {
+    owner = "gershwin-desktop";
+    repo = "gershwin-terminal";
+    rev = "e52b9bc8401f9e28f322001dce8e2d45632bdedd";
+    hash = "sha256-NqYSfCH93M0Gx9hdqWOkG3u9TxgG6TToe9OKZkAd/cI=";
+  };
+
+  patches = [
+    ./patches/TerminalViewGNU.patch
+  ];
+
+  nativeBuildInputs = [
+    wrapGNUstepAppsHook
+  ];
+
+  buildInputs = [
+    libx11
+    gnustep-back
+  ];
+
+  meta = {
+    homepage = "https://github.com/gershwin-desktop/gershwin-terminal";
+    description = "The terminal emulator for Gershwin Desktop";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "Terminal";
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+  };
+  platforms = lib.platforms.linux;
+}
diff --git a/pkgs/by-name/ge/gershwin-terminal/patches/TerminalViewGNU.patch b/pkgs/by-name/ge/gershwin-terminal/patches/TerminalViewGNU.patch
new file mode 100644
index 000000000000..6b70f2107bff
--- /dev/null
+++ b/pkgs/by-name/ge/gershwin-terminal/patches/TerminalViewGNU.patch
@@ -0,0 +1,15 @@
+diff --git a/TerminalView.m b/TerminalView.m
+index ce6ee16..522d4b9 100644
+--- a/TerminalView.m
++++ b/TerminalView.m
+@@ -44,9 +44,6 @@
+ #  include <termios.h>
+ #  include <util.h>
+ #  include <sys/ioctl.h>
+-#elif defined (__GNU__)
+-#else
+-#  include <termio.h>
+ #endif
+ 
+ #include <sys/time.h>
+
