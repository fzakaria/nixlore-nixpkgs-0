From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] solanum: select debug optimized build type
Date: Thu, 26 Mar 2026 03:03:27 +0000
Message-ID: <503577.patch.3369c6bc394e@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/3369c6bc394e82953f8911ac10d80946a3eab85a
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what upstream assumes and it provides a good mix of performance
and debuggability.
---
 pkgs/by-name/so/solanum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index e047951639bc..ec3dc8ba8843 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/install_emptydir/d" meson.build
   '';
 
+  mesonBuildType = "debugoptimized";
   mesonFlags = [
     # (lib.mesonOption "custom_version" finalAttrs.src.rev)
     (lib.mesonBool "fhs_paths" true)
