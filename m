From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: fix riscv64-linux build
Date: Sat, 12 Sep 2026 12:25:40 +0000
Message-ID: <562573.patch.8200dff44f0b@nixpkgs.nixlore.dev>
In-Reply-To: <562573@nixpkgs.nixlore.dev>
References: <562573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562573/commits/8200dff44f0b3bc99cfa61fd8d9f8d80cea8727f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index a4c44e3fd0a3..3376a9d1a59d 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -31,7 +31,9 @@
   libGL,
   mbedtls,
   wrapGAppsHook3,
-  scriptingSupport ? true,
+  # LuaJIT is unavailable on riscv64
+  # https://github.com/LuaJIT/LuaJIT/issues/628
+  scriptingSupport ? lib.meta.availableOn stdenv.hostPlatform luajit,
   luajit,
   swig,
   python3,
@@ -39,7 +41,7 @@
   alsa-lib,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  browserSupport ? true,
+  browserSupport ? lib.meta.availableOn stdenv.hostPlatform cef-binary,
   cef-binary,
   pciutils,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
@@ -264,6 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "i686-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     mainProgram = "obs";
   };
