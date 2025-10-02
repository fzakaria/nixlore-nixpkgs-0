From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadered: drop
Date: Thu, 02 Oct 2025 00:34:15 +0000
Message-ID: <447859.patch.9d8455e23154@nixpkgs.nixlore.dev>
In-Reply-To: <447859@nixpkgs.nixlore.dev>
References: <447859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447859/commits/9d8455e23154927cd99c85fdf3f22ce045af83d8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../sh/shadered/install_path_fix.patch        | 13 -----
 pkgs/by-name/sh/shadered/package.nix          | 52 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shadered/install_path_fix.patch
 delete mode 100644 pkgs/by-name/sh/shadered/package.nix

diff --git a/pkgs/by-name/sh/shadered/install_path_fix.patch b/pkgs/by-name/sh/shadered/install_path_fix.patch
deleted file mode 100644
index 6b39ca696b90..000000000000
--- a/pkgs/by-name/sh/shadered/install_path_fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 55eb05c..18f7fc3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -234,7 +234,7 @@ endif()
- 
- set(BINARY_INST_DESTINATION "bin")
- set(RESOURCE_INST_DESTINATION "share/shadered")
--install(PROGRAMS bin/SHADERed DESTINATION "${BINARY_INST_DESTINATION}" RENAME shadered)
-+install(PROGRAMS ${CMAKE_CURRENT_BINARY_DIR}/bin/SHADERed DESTINATION "${BINARY_INST_DESTINATION}" RENAME shadered)
- install(DIRECTORY bin/data bin/templates bin/themes bin/plugins DESTINATION "${RESOURCE_INST_DESTINATION}")
- 
- if (UNIX AND NOT APPLE)
diff --git a/pkgs/by-name/sh/shadered/package.nix b/pkgs/by-name/sh/shadered/package.nix
deleted file mode 100644
index 032b363ddf7e..000000000000
--- a/pkgs/by-name/sh/shadered/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  sfml,
-  glm,
-  python3,
-  glew,
-  pkg-config,
-  SDL2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "SHADERed";
-  version = "1.5.6";
-
-  src = fetchFromGitHub {
-    owner = "dfranx";
-    repo = "SHADERed";
-    tag = "v${version}";
-    fetchSubmodules = true;
-    sha256 = "0drf8wwx0gcmi22jq2yyjy7ppxynfq172wqakchscm313j248fjr";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    glew
-    glm
-    python3
-    sfml
-  ];
-
-  patches = [
-    ./install_path_fix.patch
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
-
-  meta = with lib; {
-    description = "Lightweight, cross-platform & full-featured shader IDE";
-    homepage = "https://github.com/dfranx/SHADERed";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ Scriptkiddi ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ad33906f1d2..556fdfd64b75 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2341,6 +2341,7 @@ mapAliases {
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
   sisco.lv2 = throw "'sisco.lv2' has been removed as it was unmaintained and broken"; # Added 2025-08-26
   sipwitch = throw "'sipwitch' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
+  shadered = throw "shadered has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
