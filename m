From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: update discord-rpc dependency
Date: Wed, 08 Oct 2025 18:04:21 +0000
Message-ID: <450011.patch.611fa68a1c23@nixpkgs.nixlore.dev>
In-Reply-To: <450011@nixpkgs.nixlore.dev>
References: <450011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450011/commits/611fa68a1c23a6c6b81fb95aa433506bf4ba4b01
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discord-rpc has been unmaintained for years. cemu has replaced it with a
new discord rpc implementation but has not cut a new release since 2.6
causing the package to not build when nixpkgs cmake bumped to version 4
---
 pkgs/by-name/ce/cemu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 2d462dfa4594..52b100884300 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -7,6 +7,7 @@
   cubeb,
   curl,
   fetchFromGitHub,
+  fetchpatch2,
   fmt_9,
   gamemode,
   glm,
@@ -66,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     # > SPIRV-Tools-opt
     ./0000-spirv-tools-opt-cmakelists.patch
     ./0002-cemu-imgui.patch
+    (fetchpatch2 {
+      url = "https://github.com/cemu-project/Cemu/commit/c1c2962b6633017cd956c6925288e2529c532ee4.diff?full_index=1";
+      sha256 = "sha256-Dz7WnCf5+Vbr/ETX71wIo/x/zPWdrsOtPH7bsL5Bd+A=";
+    })
   ];
 
   nativeBuildInputs = [
