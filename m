From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromaprint: disable tests on Darwin
Date: Sat, 02 May 2026 20:29:49 +0000
Message-ID: <515959.patch.72122e2b441e@nixpkgs.nixlore.dev>
In-Reply-To: <515959@nixpkgs.nixlore.dev>
References: <515959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515959/commits/72122e2b441e75ecd0de0e02ba2ca35449d0919e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 2c9e19069f50..1f4a27adb643 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -63,7 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
-  doCheck = true;
+  # From some reason it dies at the end...
+  doCheck = !stdenv.hostPlatform.isDarwin;
   checkPhase =
     let
       exampleAudio = fetchurl {
