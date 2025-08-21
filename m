From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] virtualbox: drop fix-graphics-driver-loading.patch
Date: Thu, 21 Aug 2025 06:19:38 +0000
Message-ID: <435491.patch.28c349266fbf@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491/commits/28c349266fbfe7e9b25c3dd1d3d38e6e025fb1ec
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/default.nix           |  1 -
 .../virtualbox/fix-graphics-driver-loading.patch    | 13 -------------
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/virtualbox/fix-graphics-driver-loading.patch

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index cb8b59ed0fbd..33ac2836c10b 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -266,7 +266,6 @@ stdenv.mkDerivation (finalAttrs: {
       ./qt-dependency-paths.patch
       # https://github.com/NixOS/nixpkgs/issues/123851
       ./fix-audio-driver-loading.patch
-      ./fix-graphics-driver-loading.patch
     ];
 
   postPatch = ''
diff --git a/pkgs/applications/virtualization/virtualbox/fix-graphics-driver-loading.patch b/pkgs/applications/virtualization/virtualbox/fix-graphics-driver-loading.patch
deleted file mode 100644
index c11dfbf293cd..000000000000
--- a/pkgs/applications/virtualization/virtualbox/fix-graphics-driver-loading.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp b/src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp
-index 1a43382..c376d6e 100644
---- a/src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp
-+++ b/src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp
-@@ -3376,7 +3376,7 @@ static DECLCALLBACK(int) vmsvga3dBackInit(PPDMDEVINS pDevIns, PVGASTATE pThis, P
-     AssertReturn(pBackend, VERR_NO_MEMORY);
-     pThisCC->svga.p3dState->pBackend = pBackend;
- 
--    rc = RTLdrLoadSystem(VBOX_D3D11_LIBRARY_NAME, /* fNoUnload = */ true, &pBackend->hD3D11);
-+    rc = RTLdrLoad(VBOX_D3D11_LIBRARY_NAME, &pBackend->hD3D11);
-     AssertRC(rc);
-     if (RT_SUCCESS(rc))
-     {
