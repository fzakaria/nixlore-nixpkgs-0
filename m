From: "Michal Atlas" <me+git@michal-atlas.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] abc-verifier: use cmake for installation
Date: Fri, 08 May 2026 16:00:29 +0000
Message-ID: <518119.patch.b36a0c117178@nixpkgs.nixlore.dev>
In-Reply-To: <518119@nixpkgs.nixlore.dev>
References: <518119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518119/commits/b36a0c1171786361011534caed5fc9ff7e8d6ec3
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also links to and exposes `libabc.so`,
instead of only exposing the binary.
---
 pkgs/by-name/ab/abc-verifier/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
index a373c8d445cd..c8aae0cd8a69 100644
--- a/pkgs/by-name/ab/abc-verifier/package.nix
+++ b/pkgs/by-name/ab/abc-verifier/package.nix
@@ -26,11 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # This prevents CMake from trying to download googletest during the build
     (lib.cmakeBool "ABC_SKIP_TESTS" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ];
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 'abc' "$out/bin/abc"
+    cmake --install .
     runHook postInstall
   '';
 
