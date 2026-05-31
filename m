From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] babl: remove -Drelocatable-bundle=no
Date: Sun, 31 May 2026 19:37:22 +0000
Message-ID: <526475.patch.15e9f0f6c271@nixpkgs.nixlore.dev>
In-Reply-To: <526475@nixpkgs.nixlore.dev>
References: <526475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526475/commits/15e9f0f6c271ec12ca9e704f00ff2b3f8718f4d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babl/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index 75fe2176ff4c..1e44a08ce840 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -46,9 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dprefix-dev=${placeholder "dev"}"
-    # On Linux, this would be disabled by default but we have -Dauto_features=enabled.
-    # Disable it on other platforms too, since I cannot test it there.
-    "-Drelocatable-bundle=no"
   ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     # Docs are opt-out in native but opt-in in cross builds.
