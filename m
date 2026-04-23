From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runzip: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Thu, 23 Apr 2026 22:42:41 +0000
Message-ID: <512937.patch.246f177fd52c@nixpkgs.nixlore.dev>
In-Reply-To: <512937@nixpkgs.nixlore.dev>
References: <512937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512937/commits/246f177fd52c05bba26b5b17a2deb1ffa5549d65
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runzip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/runzip/package.nix b/pkgs/by-name/ru/runzip/package.nix
index 1beae9283ca6..69a35051275c 100644
--- a/pkgs/by-name/ru/runzip/package.nix
+++ b/pkgs/by-name/ru/runzip/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tests/check-runzip.sh
   '';
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=implicit-int"
     "-Wno-error=incompatible-pointer-types"
