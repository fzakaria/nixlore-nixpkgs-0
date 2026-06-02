From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 02 Jun 2026 05:16:00 +0000
Message-ID: <526979.patch.cddc80baa34b@nixpkgs.nixlore.dev>
In-Reply-To: <526979@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979/commits/cddc80baa34b2c091e04972164d186fd50ff730c
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmlinux-to-elf/package.nix | 65 ++++++++++++++++++----
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
index 3fef7b3aa060..cceb196addc3 100644
--- a/pkgs/by-name/vm/vmlinux-to-elf/package.nix
+++ b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
@@ -1,31 +1,72 @@
 {
-  lib,
   fetchFromGitHub,
+  gobject-introspection,
+  gtk4,
+  lib,
+  libadwaita,
   python3Packages,
+  withGui ? false,
+  wrapGAppsHook4,
 }:
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: rec {
   pname = "vmlinux-to-elf";
-  version = "0-unstable-2024-07-20";
+  version = "1.4.0";
+
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marin-m";
     repo = "vmlinux-to-elf";
-    rev = "da14e789596d493f305688e221e9e34ebf63cbb8";
-    hash = "sha256-GVoUIeJeLWCEFzrwiLX2h627ygQ7lX1qMp3hHT5O8O0=";
+    rev = version;
+    hash = "sha256-IYt0OsJHaVfEWNr6YbSJrH0Bm6y+kTrLz10rJkYcWCE=";
   };
 
   build-system = with python3Packages; [
-    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs =
+    (with python3Packages; [
+      pythonRelaxDepsHook
+    ])
+    ++ lib.optionals withGui [
+      wrapGAppsHook4
+      gobject-introspection
+    ];
+
+  buildInputs = lib.optionals withGui [
+    gtk4
+    libadwaita
   ];
 
-  dependencies = with python3Packages; [
-    setuptools
-    python-lzo
-    zstandard
-    lz4
+  __structuredAttrs = true;
+
+  pythonRelaxDeps = [ "pygobject" ];
+
+  dependencies =
+    with python3Packages;
+    [
+      peewee
+      zstandard
+      lz4
+      minilzo
+    ]
+    ++ lib.optionals withGui optional-dependencies.gui;
+
+  optional-dependencies.gui = with python3Packages; [
+    pygobject3
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postInstall = lib.optionalString (!withGui) ''
+    rm -f $out/bin/vmlinux-to-elf-gui
+  '';
+
   meta = {
     homepage = "https://github.com/marin-m/vmlinux-to-elf";
     description = "Converts a vmlinux/vmlinuz/bzImage/zImage kernel image to an ELF file";
@@ -34,4 +75,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.fidgetingbits ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 208af0a788d0..eb58773d04d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10257,6 +10257,8 @@ with pkgs;
       }
     );
 
+  vmlinux-to-elf-gui = vmlinux-to-elf.override { withGui = true; };
+
   py-wacz = with python3Packages; toPythonApplication wacz;
 
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
