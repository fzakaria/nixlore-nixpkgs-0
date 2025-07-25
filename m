From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Fri, 25 Jul 2025 14:16:38 +0000
Message-ID: <428353.patch.cff34b636254@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353/commits/cff34b636254c630c9cac9d0bdb76c0b00ad4e48
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/default.nix                  |  1 +
 pkgs/kde/plasma/plasma-bigscreen/default.nix | 63 ++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/kde/plasma/plasma-bigscreen/default.nix

diff --git a/pkgs/kde/plasma/default.nix b/pkgs/kde/plasma/default.nix
index 865d667f33af..4fda3404291c 100644
--- a/pkgs/kde/plasma/default.nix
+++ b/pkgs/kde/plasma/default.nix
@@ -40,6 +40,7 @@
   oxygen-sounds = callPackage ./oxygen-sounds { };
   plasma-activities = callPackage ./plasma-activities { };
   plasma-activities-stats = callPackage ./plasma-activities-stats { };
+  plasma-bigscreen = callPackage ./plasma-bigscreen { };
   plasma-browser-integration = callPackage ./plasma-browser-integration { };
   plasma-desktop = callPackage ./plasma-desktop { };
   plasma-dialer = callPackage ./plasma-dialer { };
diff --git a/pkgs/kde/plasma/plasma-bigscreen/default.nix b/pkgs/kde/plasma/plasma-bigscreen/default.nix
new file mode 100644
index 000000000000..ef32daacb0ed
--- /dev/null
+++ b/pkgs/kde/plasma/plasma-bigscreen/default.nix
@@ -0,0 +1,63 @@
+{
+  mkKdeDerivation,
+  lib,
+  fetchgit,
+  pkg-config,
+  ki18n,
+  kdeclarative,
+  kcmutils,
+  knotifications,
+  kio,
+  kwayland,
+  kwindowsystem,
+  plasma-workspace,
+  qtmultimedia,
+}:
+mkKdeDerivation {
+  pname = "plasma-bigscreen";
+  version = "unstable-2025-07-25";
+
+  src = fetchgit {
+    url = "https://invent.kde.org/plasma/plasma-bigscreen.git";
+    rev = "37dcff3aa008256f0c2260fbf66e4382d0391ac4";
+    hash = "sha256-Xzp9OuR5UOPi0NWJIXP4l4ys73vcqOj/iVmcA/bIlDw=";
+  };
+
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    ki18n
+    kdeclarative
+    kcmutils
+    knotifications
+    kio
+    kwayland
+    kwindowsystem
+    plasma-workspace
+    qtmultimedia
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/plasma-bigscreen-wayland.in \
+      --replace @KDE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"
+
+    # Plasma version numbers are required to match, but we are building an
+    # unreleased package against a stable Plasma release.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(PROJECT_VERSION "6.4.80")' 'set(PROJECT_VERSION "${plasma-workspace.version}")'
+  '';
+
+  preFixup = ''
+    wrapQtApp $out/bin/plasma-bigscreen-wayland
+  '';
+
+  passthru.providedSessions = [
+    "plasma-bigscreen-wayland"
+  ];
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+  };
+}
