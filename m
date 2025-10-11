From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opae: drop
Date: Sat, 11 Oct 2025 14:03:15 +0000
Message-ID: <451005.patch.da41efc0e310@nixpkgs.nixlore.dev>
In-Reply-To: <451005@nixpkgs.nixlore.dev>
References: <451005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451005/commits/da41efc0e310e19cbbca1e223b0261c3ddc2666e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corresponding package has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/op/opae/package.nix | 67 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/op/opae/package.nix

diff --git a/pkgs/by-name/op/opae/package.nix b/pkgs/by-name/op/opae/package.nix
deleted file mode 100644
index 1606a77b60d8..000000000000
--- a/pkgs/by-name/op/opae/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libuuid,
-  json_c,
-  doxygen,
-  perl,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opae";
-  version = "1.0.0";
-
-  # the tag has a silly name for some reason. drop this in the future if
-  # possible
-  tver = "${version}-5";
-
-  src = fetchFromGitHub {
-    owner = "opae";
-    repo = "opae-sdk";
-    tag = tver;
-    sha256 = "1dmkpnr9dqxwjhbdzx2r3fdfylvinda421yyg319am5gzlysxwi8";
-  };
-
-  doCheck = false;
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=format-truncation"
-    "-Wno-error=address-of-packed-member"
-    "-Wno-array-bounds"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    perl
-    python3.pkgs.sphinx
-  ];
-  buildInputs = [
-    libuuid
-    json_c
-    python3
-  ];
-
-  # Set the Epoch to 1980; otherwise the Python wheel/zip code
-  # gets very angry
-  preConfigure = ''
-    find . -type f | while read file; do
-      touch -d @315532800 $file;
-    done
-  '';
-
-  cmakeFlags = [ "-DBUILD_ASE=1" ];
-
-  meta = with lib; {
-    description = "Open Programmable Acceleration Engine SDK";
-    homepage = "https://01.org/opae";
-    license = licenses.bsd3;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ thoughtpolice ];
-    # Needs a major update, not compatible with gcc-11.
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8880d26a6e64..39f7e0163407 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1981,6 +1981,7 @@ mapAliases {
   oneDNN_2 = throw "oneDNN_2 has been removed as it was only used by rocmPackages.migraphx"; # added 2025-07-18
   onevpl-intel-gpu = lib.warnOnInstantiate "onevpl-intel-gpu has been renamed to vpl-gpu-rt" vpl-gpu-rt; # Added 2024-06-04
   onthespot = throw "onethespot has been removed due to lack of upstream maintenance"; # Added 2025-09-26
+  opae = throw "opae has been removed because it has been marked as broken since June 2023."; # Added 2025-10-11
   openai-triton-llvm = triton-llvm; # added 2024-07-18
   openai-whisper-cpp = whisper-cpp; # Added 2024-12-13
   openbabel2 = throw "openbabel2 has been removed, as it was unused and unmaintained upstream; please use openbabel"; # Added 2025-09-17
