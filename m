From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boolector: drop
Date: Wed, 04 Nov 2026 04:43:46 +0000
Message-ID: <582986.patch.1808f120e5c6@nixpkgs.nixlore.dev>
In-Reply-To: <582986@nixpkgs.nixlore.dev>
References: <582986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582986/commits/1808f120e5c672d9bc5fb2df5d736f20b99525a1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/boolector/boolector) was
archived on 23 August 2024, quoting that "active development and
maintenance has stopped."

The project recommends `bitwuzla` as a successor, which is packaged in
Nixpkgs.
---
 pkgs/by-name/bo/boolector/package.nix | 81 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/bo/boolector/package.nix

diff --git a/pkgs/by-name/bo/boolector/package.nix b/pkgs/by-name/bo/boolector/package.nix
deleted file mode 100644
index 363d7b373a37..000000000000
--- a/pkgs/by-name/bo/boolector/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  python3,
-  cmake,
-  lingeling,
-  btor2tools,
-  gtest,
-  gmp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "boolector";
-  version = "3.2.4";
-
-  src = fetchFromGitHub {
-    owner = "boolector";
-    repo = "boolector";
-    tag = finalAttrs.version;
-    hash = "sha256-CKhaPaWUB6Fz0LfnCl81LVmTebCWzTvZLKeC0KH3by4=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gtest
-  ];
-  buildInputs = [
-    lingeling
-    btor2tools
-    gmp
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DUSE_LINGELING=YES"
-    "-DBtor2Tools_INCLUDE_DIR=${btor2tools.dev}/include/btor2parser"
-  ]
-  ++ (lib.optional (gmp != null) "-DUSE_GMP=YES");
-
-  nativeCheckInputs = [ python3 ];
-  doCheck = true;
-  preCheck =
-    let
-      var = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    # tests modelgen and modelgensmt2 spawn boolector in another processes and
-    # macOS strips DYLD_LIBRARY_PATH, hardcode it for testing
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp -r bin bin.back
-      install_name_tool -change libboolector.dylib $(pwd)/lib/libboolector.dylib bin/boolector
-    ''
-    + ''
-      export ${var}=$(readlink -f lib)
-      patchShebangs ..
-    '';
-
-  postCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    rm -rf bin
-    mv bin.back bin
-  '';
-
-  # this is what haskellPackages.boolector expects
-  postInstall = ''
-    cp $out/include/boolector/boolector.h $out/include/boolector.h
-    cp $out/include/boolector/btortypes.h $out/include/btortypes.h
-  '';
-
-  meta = {
-    description = "Extremely fast SMT solver for bit-vectors and arrays";
-    homepage = "https://boolector.github.io";
-    license = lib.licenses.mit;
-    platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1416ae981491..8c1aeb5a591b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -451,6 +451,7 @@ mapAliases {
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
   bodyclose = throw "'bodyclose' has been removed because it was broken for an entire release cycle."; # Added 2026-05-31
   bombono = throw "'bombono' has been removed as it is abandoned upstream and depends on deprecated gtk2"; # Added 2026-07-31
+  boolector = throw "'boolector' has been removed because it is archived upstream. Consider 'bitwuzla' as an alternative."; # Added 2026-11-04
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   bosun = throw "bosun has been removed as upstream stopped maintenance"; # Added 2026-07-16
   botamusique = throw "botamusique has been removed as upstream stopped maintenance"; # Added 2026-06-28
