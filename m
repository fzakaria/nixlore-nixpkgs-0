From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sail-riscv: migrate to by-name
Date: Sat, 30 May 2026 13:30:41 +0000
Message-ID: <525957.patch.f4229c6066ea@nixpkgs.nixlore.dev>
In-Reply-To: <525957@nixpkgs.nixlore.dev>
References: <525957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525957/commits/f4229c6066eab4e9b17d50abb9386e50b586b8ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b310447bfc91c12308f92176ec37a8fdd1dd9192)
---
 .../virtualization/sail-riscv/default.nix     | 45 ------------------
 pkgs/by-name/sa/sail-riscv/package.nix        | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/sail-riscv/default.nix
 create mode 100644 pkgs/by-name/sa/sail-riscv/package.nix

diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
deleted file mode 100644
index c44d674fa7e4..000000000000
--- a/pkgs/applications/virtualization/sail-riscv/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  cmake,
-  gmp,
-  pkg-config,
-  sail,
-  ninja,
-  z3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sail-riscv";
-  version = "0.8";
-
-  src = fetchFromGitHub {
-    owner = "riscv";
-    repo = "sail-riscv";
-    rev = version;
-    hash = "sha256-50ATe3DQcdyNOqP85mEMyEwxzpBOplzRN9ulaJNo9zo=";
-  };
-
-  nativeBuildInputs = [
-    z3
-    cmake
-    pkg-config
-    ninja
-    sail
-  ];
-  buildInputs = [
-    gmp
-  ];
-  strictDeps = true;
-
-  # sail-riscv 0.8 fails to install without compressed_changelog
-  ninjaFlags = [ "compressed_changelog" ];
-
-  meta = {
-    homepage = "https://github.com/riscv/sail-riscv";
-    description = "Formal specification of the RISC-V architecture, written in Sail";
-    maintainers = [ ];
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/by-name/sa/sail-riscv/package.nix b/pkgs/by-name/sa/sail-riscv/package.nix
new file mode 100644
index 000000000000..a27b9c4e0ca5
--- /dev/null
+++ b/pkgs/by-name/sa/sail-riscv/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  z3,
+  cmake,
+  ninja,
+  pkg-config,
+  ocamlPackages,
+
+  gmp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sail-riscv";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "riscv";
+    repo = "sail-riscv";
+    rev = finalAttrs.version;
+    hash = "sha256-50ATe3DQcdyNOqP85mEMyEwxzpBOplzRN9ulaJNo9zo=";
+  };
+
+  nativeBuildInputs = [
+    z3
+    cmake
+    pkg-config
+    ninja
+    ocamlPackages.sail
+  ];
+  buildInputs = [
+    gmp
+  ];
+  strictDeps = true;
+
+  # sail-riscv 0.8 fails to install without compressed_changelog
+  ninjaFlags = [ "compressed_changelog" ];
+
+  meta = {
+    homepage = "https://github.com/riscv/sail-riscv";
+    description = "Formal specification of the RISC-V architecture, written in Sail";
+    maintainers = [ ];
+    license = lib.licenses.bsd2;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d05a98f23b33..04ab9b18c12b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11635,10 +11635,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  sail-riscv = callPackage ../applications/virtualization/sail-riscv {
-    inherit (ocamlPackages) sail;
-  };
-
   mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
 
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
