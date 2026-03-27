From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: use cargoShortTarget for RUST_TARGET_DIR in cross compilation
Date: Fri, 27 Mar 2026 17:00:50 +0000
Message-ID: <504155.patch.d81dcd939a7c@nixpkgs.nixlore.dev>
In-Reply-To: <504155@nixpkgs.nixlore.dev>
References: <504155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504155/commits/d81dcd939a7c72babddff10a2d6b4742254e35ef
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 3d193e8055e2..fec62fc328b6 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) ''
     substituteInPlace Makefile \
       --replace-fail "RUST_TARGET_DIR = target/" \
-                     "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.rustcTargetSpec}/"
+                     "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
   '';
 
   nativeBuildInputs = [
