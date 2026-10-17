From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lean3: drop
Date: Sat, 17 Oct 2026 16:16:55 +0000
Message-ID: <575317.patch.6d3761785e55@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317/commits/6d3761785e558f5028d4c0747d54b158675b1fc2
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer maintained and broken
---
 doc/release-notes/rl-2611.section.md |  3 +-
 pkgs/by-name/le/lean3/package.nix    | 71 ----------------------------
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/le/lean3/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1a272dc54c01..0f082eeca0a3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -118,8 +118,7 @@
  -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
 - `lean` now refers to Lean 4 instead of Lean 3.
-  Lean 3 remains available as `lean3`, and Lean 4 remains available as `lean4`.
-  Users who need Lean 3 should replace `lean` with `lean3` in their configurations.
+  Lean 3 is unmaintained and has been removed from Nixpkgs.
 
 - `lego` has been updated to 5.x, which has a changed CLI and state layout.
   See [upstream's v4 to v5 CLI migration guide](https://go-acme.github.io/lego/migration/cli/) for details.
diff --git a/pkgs/by-name/le/lean3/package.nix b/pkgs/by-name/le/lean3/package.nix
deleted file mode 100644
index 7e6510c6053d..000000000000
--- a/pkgs/by-name/le/lean3/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gmp,
-  coreutils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lean";
-  version = "3.51.1c"; # last version
-
-  src = fetchFromGitHub {
-    owner = "leanprover-community";
-    repo = "lean";
-    # lean's version string contains the commit sha1 it was built
-    # from. this is then used to check whether an olean file should be
-    # rebuilt. don't use a tag as rev because this will get replaced into
-    # src/githash.h.in in preConfigure.
-    rev = "f91b574c40ad862c5134d48995ad083fe48e4cd4";
-    hash = "sha256-Z2DohYFZF58KVzXlmIoXl6y9jsiRuZaCLOesjpwosz0=";
-  };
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
-    broken = true;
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
