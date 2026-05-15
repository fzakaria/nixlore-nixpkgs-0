From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssimulacra2: fix linux intel build
Date: Fri, 15 May 2026 00:23:17 +0000
Message-ID: <520276.patch.d93204f578ab@nixpkgs.nixlore.dev>
In-Reply-To: <520276@nixpkgs.nixlore.dev>
References: <520276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520276/commits/d93204f578ab97f526933a62fe170f727553c518
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssimulacra2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ss/ssimulacra2/package.nix b/pkgs/by-name/ss/ssimulacra2/package.nix
index 9c7fb5839bdb..d7ce465793ac 100644
--- a/pkgs/by-name/ss/ssimulacra2/package.nix
+++ b/pkgs/by-name/ss/ssimulacra2/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-v2HyyHtBydr7QiI83DW1yRv2kWjUOGxFT6mmdrN9XPo=";
       };
       patches = [ ];
+      postPatch = ''
+        substituteInPlace CMakeLists.txt --replace-fail "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 17)"
+      '';
     })
     lcms2
     giflib
@@ -55,5 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.viraptor ];
     license = lib.licenses.bsd3;
     description = "Perceptual image comparison tool";
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
