From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] owl: drop
Date: Sun, 24 May 2026 20:02:26 +0000
Message-ID: <523747.patch.7244c725a05c@nixpkgs.nixlore.dev>
In-Reply-To: <523747@nixpkgs.nixlore.dev>
References: <523747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523747/commits/7244c725a05cd163ca6ed60a92f2d2968aba1080
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

owl is broken [1] and has seen no upstream activity since
January 2022 [2].

[1] https://hydra.nixos.org/build/329616536
[2] https://github.com/seemoo-lab/owl
---
 pkgs/by-name/ow/owl/package.nix | 48 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/ow/owl/package.nix

diff --git a/pkgs/by-name/ow/owl/package.nix b/pkgs/by-name/ow/owl/package.nix
deleted file mode 100644
index a71b8bc050b3..000000000000
--- a/pkgs/by-name/ow/owl/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  libev,
-  libnl,
-  libpcap,
-}:
-
-stdenv.mkDerivation {
-  pname = "owl";
-  version = "0-unstable-2022-01-30";
-
-  src = fetchFromGitHub {
-    owner = "seemoo-lab";
-    repo = "owl";
-    rev = "8e4e840b212ae5a09a8a99484be3ab18bad22fa7";
-    hash = "sha256-kFk+JFLGWGBu5FPH3qp/Bxa6t04f1kpeHz3H8GNF3fg=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libev
-    libnl
-    libpcap
-  ];
-
-  postPatch = ''
-    substituteInPlace googletest/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.8)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace googletest/{googlemock,googletest}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
-
-    # https://gcc.gnu.org/gcc-15/porting_to.html#header-dep-changes
-    sed -e '1i #include <cstdint>' -i googletest/googletest/src/gtest-death-test.cc
-  '';
-
-  meta = {
-    description = "Open Apple Wireless Direct Link (AWDL) implementation written in C";
-    homepage = "https://owlink.org/";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "owl";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8357ab09d3f9..06d3cb853b79 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1763,6 +1763,7 @@ mapAliases {
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
+  owl = throw "'owl' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-24
   pactorio = throw "'pactorio' has been removed, as it has been unmaintained upstream since February 2024"; # Added 2026-01-01
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
