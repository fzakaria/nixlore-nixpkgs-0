From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sail-riscv: migrate to by-name, modernize derivation
Date: Fri, 06 Feb 2026 15:31:58 +0000
Message-ID: <487654.patch.fc61a76599b8@nixpkgs.nixlore.dev>
In-Reply-To: <487654@nixpkgs.nixlore.dev>
References: <487654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487654/commits/fc61a76599b8148923d2a8734e757714189fa9b2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/sail-riscv/default.nix     | 45 -------------------
 pkgs/by-name/sa/sail-riscv/package.nix        | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 45 insertions(+), 49 deletions(-)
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
index 000000000000..d01221ef1a17
--- /dev/null
+++ b/pkgs/by-name/sa/sail-riscv/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  gmp,
+  pkg-config,
+  ocamlPackages,
+  ninja,
+  z3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sail-riscv";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "riscv";
+    repo = "sail-riscv";
+    tag = finalAttrs.version;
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
index 3e48ec77acdb..52739a26918b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12758,10 +12758,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  sail-riscv = callPackage ../applications/virtualization/sail-riscv {
-    inherit (ocamlPackages) sail;
-  };
-
   mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
 
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
