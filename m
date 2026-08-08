From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libudev-zero: actually pass list to lib.optionals
Date: Sat, 08 Aug 2026 02:12:18 +0000
Message-ID: <550369.patch.f2178cee82f9@nixpkgs.nixlore.dev>
In-Reply-To: <550369@nixpkgs.nixlore.dev>
References: <550369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550369/commits/f2178cee82f998f4ba8a4777d77abbd2b3a1e29f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-zero/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libudev-zero/package.nix b/pkgs/by-name/li/libudev-zero/package.nix
index 9c42647ef9a4..e10e42702b40 100644
--- a/pkgs/by-name/li/libudev-zero/package.nix
+++ b/pkgs/by-name/li/libudev-zero/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   # non-install target that builds everything anyway.
   dontBuild = true;
 
-  installTargets = lib.optionals stdenv.hostPlatform.isStatic "install-static";
+  installTargets = lib.optionals stdenv.hostPlatform.isStatic [ "install-static" ];
 
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
