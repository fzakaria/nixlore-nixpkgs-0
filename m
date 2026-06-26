From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argc: use `pkgsCross.gnu64` for cross test on Darwin too
Date: Fri, 26 Jun 2026 07:00:06 +0000
Message-ID: <535513.patch.eae528082df3@nixpkgs.nixlore.dev>
In-Reply-To: <535513@nixpkgs.nixlore.dev>
References: <535513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535513/commits/eae528082df38313afe61947296a046c1be9ef70
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argc/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 034cb0d210e9..f038fec73678 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -55,14 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
     tests = {
       cross =
-        (
-          if stdenv.hostPlatform.isDarwin then
-            if stdenv.hostPlatform.isAarch64 then pkgsCross.x86_64-darwin else pkgsCross.aarch64-darwin
-          else if stdenv.hostPlatform.isAarch64 then
-            pkgsCross.gnu64
-          else
-            pkgsCross.aarch64-multiplatform
-        ).argc;
+        (if stdenv.hostPlatform.isAarch64 then pkgsCross.gnu64 else pkgsCross.aarch64-multiplatform).argc;
     };
   };
 
