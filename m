From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] amdvlk: disable ray tracing support for `i686-linux`
Date: Sat, 16 Aug 2025 04:22:36 +0000
Message-ID: <434139.patch.3ba3a7a5f237@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139/commits/3ba3a7a5f237aa58e90bb3e832b368137bb7a1e9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdvlk/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/am/amdvlk/package.nix b/pkgs/by-name/am/amdvlk/package.nix
index d743655d1eba..8b6d97d3bcae 100644
--- a/pkgs/by-name/am/amdvlk/package.nix
+++ b/pkgs/by-name/am/amdvlk/package.nix
@@ -85,6 +85,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeDir = "../drivers/xgl";
 
+  cmakeFlags = [
+    # There is some incredibly cursed issue with
+    # `directx-shader-compiler` flagging up compiler errors only on
+    # `i686-linux` and only when it has been compiled with a recent
+    # GCC. Since few 32‐bit games are going to use ray tracing anyway,
+    # we just disable it for now. Arch has done this since 2022.
+    #
+    # See:
+    # * <https://github.com/NixOS/nixpkgs/issues/216294>
+    # * <https://github.com/GPUOpen-Drivers/gpurt/issues/5>
+    # * <https://gitlab.archlinux.org/archlinux/packaging/packages/lib32-amdvlk/-/commit/905d9bc2cf4a003b3d367537b5e120d9771cce16>
+    (lib.cmakeBool "VKI_RAY_TRACING" (!(stdenv.hostPlatform.isx86 && stdenv.hostPlatform.is32bit)))
+  ];
+
   installPhase = ''
     runHook preInstall
 
