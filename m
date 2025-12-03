From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elf-dissector: unstable-2023-12-24 -> 0.0.1-unstable-2025-11-05
Date: Wed, 03 Dec 2025 20:44:26 +0000
Message-ID: <467594.patch.19098cc97024@nixpkgs.nixlore.dev>
In-Reply-To: <467594@nixpkgs.nixlore.dev>
References: <467594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467594/commits/19098cc97024022558170c23469e979e3c18d0e4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/elf-dissector/default.nix | 13 ++++++-------
 ...d_for_src_lib_disassembler_disassembler.diff | 17 -----------------
 pkgs/top-level/all-packages.nix                 |  2 +-
 3 files changed, 7 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/misc/elf-dissector/fix_build_for_src_lib_disassembler_disassembler.diff

diff --git a/pkgs/applications/misc/elf-dissector/default.nix b/pkgs/applications/misc/elf-dissector/default.nix
index d703d4d08ff2..1ad9d4a61612 100644
--- a/pkgs/applications/misc/elf-dissector/default.nix
+++ b/pkgs/applications/misc/elf-dissector/default.nix
@@ -10,24 +10,21 @@
   libdwarf,
   libopcodes,
   wrapQtAppsHook,
+  qt6,
 }:
 
 stdenv.mkDerivation {
   pname = "elf-dissector";
-  version = "unstable-2023-12-24";
+  version = "0.0.1-unstable-2025-11-05";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "sdk";
     repo = "elf-dissector";
-    rev = "613538bd1d87ce72d5115646551a49cf7ff2ee34";
-    hash = "sha256-fQFGFw8nZHMs8J1W2CcHAJCdcvaY2l2/CySyBSsKpyE=";
+    rev = "37aa18d16e0f1a4fca5a276473ae37b2b93f623d";
+    hash = "sha256-O9b6lgJt5SwTwIEohkYpwWxnN0R0w7oEZGrDgj3aGOs=";
   };
 
-  patches = [
-    ./fix_build_for_src_lib_disassembler_disassembler.diff
-  ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -35,6 +32,8 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
+    qt6.qtbase
+    qt6.qttools
     kitemmodels
     libiberty
     elfutils
diff --git a/pkgs/applications/misc/elf-dissector/fix_build_for_src_lib_disassembler_disassembler.diff b/pkgs/applications/misc/elf-dissector/fix_build_for_src_lib_disassembler_disassembler.diff
deleted file mode 100644
index ccc31c45ccde..000000000000
--- a/pkgs/applications/misc/elf-dissector/fix_build_for_src_lib_disassembler_disassembler.diff
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/lib/disassmbler/disassembler.cpp b/src/lib/disassmbler/disassembler.cpp
-index 8ff058e..dbd4bbe 100644
---- a/src/lib/disassmbler/disassembler.cpp
-+++ b/src/lib/disassmbler/disassembler.cpp
-@@ -144,11 +144,7 @@ QString Disassembler::disassembleBinutils(const unsigned char* data, uint64_t si
-     QString result;
-     disassembler_ftype disassemble_fn;
-     disassemble_info info;
--#if BINUTILS_VERSION >= BINUTILS_VERSION_CHECK(2, 39)
--    INIT_DISASSEMBLE_INFO(info, &result, qstring_printf, fprintf_styled);
--#else
--    INIT_DISASSEMBLE_INFO(info, &result, qstring_printf);
--#endif
-+    INIT_DISASSEMBLE_INFO(info, &result, qstring_printf, qstring_printf);
- 
-     info.application_data = this;
-     info.flavour = bfd_target_elf_flavour;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c7e682c3436..cf01a17bf465 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10585,7 +10585,7 @@ with pkgs;
 
   electrum-ltc = libsForQt5.callPackage ../applications/misc/electrum/ltc.nix { };
 
-  elf-dissector = libsForQt5.callPackage ../applications/misc/elf-dissector { };
+  elf-dissector = kdePackages.callPackage ../applications/misc/elf-dissector { };
 
   inherit (recurseIntoAttrs (callPackage ../applications/editors/emacs { }))
     emacs30
