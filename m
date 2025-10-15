From: "Alexander V. Nikolaev" <avnick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: add pkg-config for build (fix crosscompilation)
Date: Wed, 15 Oct 2025 12:29:14 +0000
Message-ID: <452240.patch.b80bd9544df7@nixpkgs.nixlore.dev>
In-Reply-To: <452240@nixpkgs.nixlore.dev>
References: <452240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452240/commits/b80bd9544df78c785106718552504076d142216d
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed now unneeded pkg-config from nativeBuildInputs

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/br/brltty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index 5885c511d333..a2bba6ec5aa2 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -29,8 +29,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-MoDYjHU6aJY9e5cgjm9InOEDGCs+jvlEurMWg9wo4RY=";
   };
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
-    pkg-config
     python3.pkgs.cython
     python3.pkgs.setuptools
     tcl # One of build scripts require tclsh
