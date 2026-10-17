From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lean: rename to lean3
Date: Sat, 17 Oct 2026 16:16:50 +0000
Message-ID: <575317.patch.8d64163084d5@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317/commits/8d64163084d545b6213bfdada1cda6392f5d7441
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean/package.nix  | 82 -------------------------------
 pkgs/by-name/le/lean3/package.nix | 82 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 82 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/le/lean/package.nix
 create mode 100644 pkgs/by-name/le/lean3/package.nix

diff --git a/pkgs/by-name/le/lean/package.nix b/pkgs/by-name/le/lean/package.nix
deleted file mode 100644
index 7311994456a5..000000000000
--- a/pkgs/by-name/le/lean/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  gmp,
-  coreutils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lean";
-  version = "3.51.0";
-
-  src = fetchFromGitHub {
-    owner = "leanprover-community";
-    repo = "lean";
-    # lean's version string contains the commit sha1 it was built
-    # from. this is then used to check whether an olean file should be
-    # rebuilt. don't use a tag as rev because this will get replaced into
-    # src/githash.h.in in preConfigure.
-    rev = "9fc1dee97a72a3e34d658aefb4b8a95ecd3d477c";
-    hash = "sha256-Vcsph4dTNLafeaTtVwJS8tWoWCgcP6pxF0ssZDE/YfM=";
-  };
-
-  patches = [
-    # Fix gcc-13 build failure
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/leanprover-community/lean/commit/21d264a66d53b0a910178ae7d9529cb5886a39b6.patch";
-      hash = "sha256-hBm2QNFS1jdoR6LUQHLReKxMKv7kbkrkrTGJ43YnvfA=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ gmp ];
-
-  cmakeDir = "../src";
-
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ];
-
-  # Running the tests is required to build the *.olean files for the core
-  # library.
-  doCheck = true;
-
-  preConfigure =
-    assert builtins.stringLength src.rev == 40;
-    ''
-      substituteInPlace src/githash.h.in \
-        --subst-var-by GIT_SHA1 "${src.rev}"
-      substituteInPlace library/init/version.lean.in \
-        --subst-var-by GIT_SHA1 "${src.rev}"
-    '';
-
-  postPatch = ''
-    patchShebangs .
-
-    sed -e '1i #include <cstdint>' -i src/util/hash.{cpp,h}
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=template-body";
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace $out/bin/leanpkg \
-      --replace "greadlink" "${coreutils}/bin/readlink"
-  '';
-
-  meta = {
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Automatic and interactive theorem prover";
-    homepage = "https://leanprover.github.io/";
-    changelog = "https://github.com/leanprover-community/lean/blob/v${version}/doc/changes.md";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-    ];
-  };
-}
diff --git a/pkgs/by-name/le/lean3/package.nix b/pkgs/by-name/le/lean3/package.nix
new file mode 100644
index 000000000000..7311994456a5
--- /dev/null
+++ b/pkgs/by-name/le/lean3/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  gmp,
+  coreutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lean";
+  version = "3.51.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover-community";
+    repo = "lean";
+    # lean's version string contains the commit sha1 it was built
+    # from. this is then used to check whether an olean file should be
+    # rebuilt. don't use a tag as rev because this will get replaced into
+    # src/githash.h.in in preConfigure.
+    rev = "9fc1dee97a72a3e34d658aefb4b8a95ecd3d477c";
+    hash = "sha256-Vcsph4dTNLafeaTtVwJS8tWoWCgcP6pxF0ssZDE/YfM=";
+  };
+
+  patches = [
+    # Fix gcc-13 build failure
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://github.com/leanprover-community/lean/commit/21d264a66d53b0a910178ae7d9529cb5886a39b6.patch";
+      hash = "sha256-hBm2QNFS1jdoR6LUQHLReKxMKv7kbkrkrTGJ43YnvfA=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gmp ];
+
+  cmakeDir = "../src";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
+  # Running the tests is required to build the *.olean files for the core
+  # library.
+  doCheck = true;
+
+  preConfigure =
+    assert builtins.stringLength src.rev == 40;
+    ''
+      substituteInPlace src/githash.h.in \
+        --subst-var-by GIT_SHA1 "${src.rev}"
+      substituteInPlace library/init/version.lean.in \
+        --subst-var-by GIT_SHA1 "${src.rev}"
+    '';
+
+  postPatch = ''
+    patchShebangs .
+
+    sed -e '1i #include <cstdint>' -i src/util/hash.{cpp,h}
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=template-body";
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace $out/bin/leanpkg \
+      --replace "greadlink" "${coreutils}/bin/readlink"
+  '';
+
+  meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Automatic and interactive theorem prover";
+    homepage = "https://leanprover.github.io/";
+    changelog = "https://github.com/leanprover-community/lean/blob/v${version}/doc/changes.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85402023569..c2986ed5f4c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9872,8 +9872,6 @@ with pkgs;
 
   isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
 
-  lean3 = lean;
-
   leo2 = callPackage ../applications/science/logic/leo2 {
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
   };
