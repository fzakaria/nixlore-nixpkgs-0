From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draco: 1.5.7 -> 1.5.9
Date: Wed, 28 Oct 2026 08:30:38 +0000
Message-ID: <579968.patch.9974d4a09697@nixpkgs.nixlore.dev>
In-Reply-To: <579968@nixpkgs.nixlore.dev>
References: <579968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579968/commits/9974d4a096971d673b138cb51042d350412d9523
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the darwin postPatch: upstream now guards the -Wl,--start-group
flags with NOT APPLE in cmake/draco_targets.cmake, so the
^Clang -> ^AppleClang substitution no longer matches and breaks the
darwin build at patchPhase.

Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/dr/draco/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
index ddc69322b098..d545bd44769f 100644
--- a/pkgs/by-name/dr/draco/package.nix
+++ b/pkgs/by-name/dr/draco/package.nix
@@ -18,21 +18,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "draco";
-  version = "1.5.7";
+  version = "1.5.9";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "draco";
     rev = finalAttrs.version;
-    hash = "sha256-Y1bwBFe3bCklZN2+TBs6mhqDKQjrezMiT5zXlPFuMew=";
+    hash = "sha256-g0RnJ5kDj6YKpk2KqbUQKrwW6NDphcl4YMjT5xrXcE0=";
   };
 
-  # ld: unknown option: --start-group
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace cmake/draco_targets.cmake \
-      --replace-fail "^Clang" "^AppleClang"
-  '';
-
   nativeBuildInputs = [
     cmake
     python3
