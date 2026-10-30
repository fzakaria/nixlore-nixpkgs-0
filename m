From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ironwail: load ironwail.pak from the store
Date: Fri, 30 Oct 2026 14:11:38 +0000
Message-ID: <580996.patch.1f74aca0509c@nixpkgs.nixlore.dev>
In-Reply-To: <580996@nixpkgs.nixlore.dev>
References: <580996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580996/commits/1f74aca0509c7db3e86b2f273dcf43f99209d6da
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes mods
---
 pkgs/by-name/ir/ironwail/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ir/ironwail/package.nix b/pkgs/by-name/ir/ironwail/package.nix
index 89732654a167..46dde3cece0b 100644
--- a/pkgs/by-name/ir/ironwail/package.nix
+++ b/pkgs/by-name/ir/ironwail/package.nix
@@ -34,6 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/Quake";
 
+  postPatch = ''
+    substituteInPlace sys_sdl_unix.c \
+      --replace-fail "host_parms->exedir = Sys_GetExeDir ();" \
+                     "host_parms->exedir = \"$out/share/ironwail\";"
+  '';
+
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
