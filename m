From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lizardfs: drop
Date: Mon, 29 Sep 2025 02:39:08 +0000
Message-ID: <447053.patch.b61e00d75e12@nixpkgs.nixlore.dev>
In-Reply-To: <447053@nixpkgs.nixlore.dev>
References: <447053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447053/commits/b61e00d75e12307b9ed23232ad51abe64c505feb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/li/lizardfs/package.nix | 70 ----------------------------
 pkgs/top-level/aliases.nix           |  2 +
 2 files changed, 2 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/li/lizardfs/package.nix

diff --git a/pkgs/by-name/li/lizardfs/package.nix b/pkgs/by-name/li/lizardfs/package.nix
deleted file mode 100644
index a7aead761da0..000000000000
--- a/pkgs/by-name/li/lizardfs/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  makeWrapper,
-  python3,
-  db,
-  fuse,
-  asciidoc,
-  libxml2,
-  libxslt,
-  docbook_xml_dtd_412,
-  docbook_xsl,
-  boost,
-  pkg-config,
-  judy,
-  pam,
-  spdlog,
-  systemdMinimal,
-  zlib, # optional
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lizardfs";
-  version = "3.13.0-rc3";
-
-  src = fetchFromGitHub {
-    owner = "lizardfs";
-    repo = "lizardfs";
-    rev = version;
-    sha256 = "sha256-rgaFhJvmA1RVDL4+vQLMC0GrdlgUlvJeZ5/JJ67C20Q=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    db
-    fuse
-    asciidoc
-    libxml2
-    libxslt
-    docbook_xml_dtd_412
-    docbook_xsl
-    zlib
-    boost
-    judy
-    pam
-    spdlog
-    python3
-    systemdMinimal
-  ];
-
-  meta = with lib; {
-    homepage = "https://lizardfs.com";
-    description = "Highly reliable, scalable and efficient distributed file system";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      rushmorem
-      shamilton
-    ];
-    # 'fprintf' was not declared in this scope
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9be2aa75960a..14fb18c9ac9e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1488,6 +1488,8 @@ mapAliases {
 
   lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
 
+  lizardfs = throw "lizardfs has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
+
   llvmPackages_git = (callPackages ../development/compilers/llvm { }).git; # Added 2024-08-02
 
   llvmPackages_9 = throw "llvmPackages_9 has been removed from nixpkgs"; # Added 2024-04-08
