From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boolector: drop
Date: Sun, 12 Oct 2025 22:22:31 +0000
Message-ID: <451484.patch.62c1eee98cc7@nixpkgs.nixlore.dev>
In-Reply-To: <451484@nixpkgs.nixlore.dev>
References: <451484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451484/commits/62c1eee98cc7d53e471f491cdcbc18263841aa90
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boolector/package.nix | 86 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/by-name/bo/boolector/package.nix

diff --git a/pkgs/by-name/bo/boolector/package.nix b/pkgs/by-name/bo/boolector/package.nix
deleted file mode 100644
index ab80bc3fbdf7..000000000000
--- a/pkgs/by-name/bo/boolector/package.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  python3,
-  fetchpatch,
-  cmake,
-  lingeling,
-  btor2tools,
-  gtest,
-  gmp,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "boolector";
-  version = "3.2.3";
-
-  src = fetchFromGitHub {
-    owner = "boolector";
-    repo = "boolector";
-    tag = version;
-    hash = "sha256-CdfpXUbU1+yEmrNyl+hvHlJfpzzzx356naim6vRafDg=";
-  };
-
-  patches = [
-    # present in master - remove after 3.2.3
-    (fetchpatch {
-      name = "update-unit-tests-to-cpp-14.patch";
-      url = "https://github.com/Boolector/boolector/commit/cc13f371c0c5093d98638ddd213dc835ef3aadf3.patch";
-      hash = "sha256-h8DBhAvUu+wXBwmvwRhHnJv3XrbEpBpvX9D1FI/+avc=";
-    })
-  ];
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
-  meta = with lib; {
-    description = "Extremely fast SMT solver for bit-vectors and arrays";
-    homepage = "https://boolector.github.io";
-    license = licenses.mit;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ba7cf1ac206..b50f862fad7e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -554,6 +554,7 @@ mapAliases {
   bloom = throw "'bloom' has been removed because it was unmaintained upstream."; # Added 2024-11-02
   bloomeetunes = throw "bloomeetunes is unmaintained and has been removed"; # Added 2025-08-26
   bmap-tools = bmaptool; # Added 2024-08-05
+  boolector = throw "boolector has been removed as it was archived in 2024 and no longer builds. Use Bitwuzla instead"; # Added 2025-10-13
   boost175 = throw "Boost 1.75 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2024-11-24
   boost184 = throw "Boost 1.84 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2024-11-24
   boost185 = throw "Boost 1.85 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2024-11-24
