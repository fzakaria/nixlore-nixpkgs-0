From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moonshine: Wrap binary with runtime xwayland dependency
Date: Tue, 03 Nov 2026 14:36:46 +0000
Message-ID: <582705.patch.68eed25cfbb3@nixpkgs.nixlore.dev>
In-Reply-To: <582705@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705/commits/68eed25cfbb310ed566709d19a8d57513eff6e25
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/moonshine.nix |  2 +-
 pkgs/by-name/mo/moonshine/package.nix           | 15 +++++++++++----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index c5824a41b3ce..03b0032d541c 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -158,7 +158,7 @@ in
       description = "Streaming server using the NVIDIA GameStream / Moonlight protocol.";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      path = [ pkgs.xwayland ] ++ cfg.extraPackages;
+      path = cfg.extraPackages;
       environment = {
         MOONSHINE_LOG = "moonshine=info";
       }
diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 3583151504db..9b2fe2f2be1c 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -1,26 +1,28 @@
 {
   _experimental-update-script-combinators,
+  aws-lc,
   bash,
   cmake,
   fetchFromGitHub,
-  pkg-config,
   lib,
+  libGL,
   libevdev,
   libgbm,
-  libGL,
   libopus,
   libx11,
   libxkbcommon,
   libxres,
+  makeBinaryWrapper,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   shaderc,
+  sqlite,
   stdenv,
   versionCheckHook,
   vulkan-loader,
-  aws-lc,
-  sqlite,
   writableTmpDirAsHomeHook,
+  xwayland,
 }:
 
 let
@@ -113,6 +115,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    makeBinaryWrapper
     pkg-config
     rustPlatform.bindgenHook
   ];
@@ -182,6 +185,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libxres
       ]
     } "$out/bin/moonshine"
+
+    # xwayland is effectively mandatory; moonshine *can* technically
+    # run without it, but many games won't work.
+    wrapProgram "$out/bin/moonshine" --prefix PATH : ${lib.makeBinPath [ xwayland ]}
   '';
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
