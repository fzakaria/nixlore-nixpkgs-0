From: "Flinner Yuu" <flinner@nand.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: 26Q2 -> 26Q3
Date: Tue, 14 Jul 2026 09:37:38 +0000
Message-ID: <541743.patch.909c8cfd039a@nixpkgs.nixlore.dev>
In-Reply-To: <541743@nixpkgs.nixlore.dev>
References: <541743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541743/commits/909c8cfd039a52180da9237a98321c69dd23e1c4
X-GitHub-Login: Flinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/The-OpenROAD-Project/OpenROAD/compare/26Q2...26Q3

Two patches carried for 26Q2 are now upstream in 26Q3 and are dropped:
- OpenSTA a5921d1ca (std::from_chars feature-test)
- OpenROAD 2a9191bc (sprintf -> snprintf, PR #10127)

The OpenSTA PinIdLess GCC-15 UB fix (still-open OpenSTA PR #346) is kept.

Built and the full `make test` suite (8101 tests) pass on x86_64-linux;
versionCheckHook confirms `openroad -version` -> 26Q3.

Assisted-by: Claude Code (Claude Opus 4.6)
---
 pkgs/by-name/op/openroad/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index b5cf5f46a198..0ee6c83f9091 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -43,14 +43,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openroad";
-  version = "26Q2";
+  version = "26Q3";
 
   src = fetchFromGitHub {
     owner = "The-OpenROAD-Project";
     repo = "OpenROAD";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-dB9PfPlp6vZ9+Th8LJE65BW9YeuUL0G4JtjzQxg6UpQ=";
+    hash = "sha256-jElAb8mM2lhGwa8wTONfQgs7esL9p1beAReJXAWns9o=";
   };
 
   nativeBuildInputs = [
@@ -104,22 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 1;
       extraPrefix = "src/sta/";
     })
-    # Feature-test std::from_chars to fix aarch64-darwin build where
-    # libcxx marks from_chars unavailable (macOS 26.0).
-    # https://github.com/The-OpenROAD-Project/OpenSTA/commit/a5921d1ca
-    (fetchpatch {
-      url = "https://github.com/The-OpenROAD-Project/OpenSTA/commit/a5921d1ca964971ada83be2c7c65bb84504fe179.patch";
-      hash = "sha256-j9BneXSIya/euYiol16swmrFkXTDZNTQwq3tPFkCLH0=";
-      stripLen = 1;
-      extraPrefix = "src/sta/";
-    })
-    # Replace deprecated sprintf with snprintf in Logger::error.
-    # macOS Apple SDK 14.4+ marks sprintf as deprecated, breaking -Werror builds.
-    # https://github.com/The-OpenROAD-Project/OpenROAD/pull/10127
-    (fetchpatch {
-      url = "https://github.com/The-OpenROAD-Project/OpenROAD/commit/2a9191bc5b2841a0c357886a2a1bc3ac0fe5271a.patch";
-      hash = "sha256-lxFZvybfG0Qpg1TyKdfZhKLYI3DSCYDE54ta6EnDBDo=";
-    })
   ];
 
   postPatch = ''
