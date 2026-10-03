From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qutebrowser: remove the PipeWire library path workaround
Date: Sat, 03 Oct 2026 14:39:32 +0000
Message-ID: <569858.patch.372e9e8c95cb@nixpkgs.nixlore.dev>
In-Reply-To: <569858@nixpkgs.nixlore.dev>
References: <569858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569858/commits/372e9e8c95cb4129a49a80ff1a0e702f7bc71370
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtWebEngine now supplies PipeWire through its own runtime path. Remove
the duplicate wrapper path and the pipewireSupport option that only
controlled it. Vulkan and Widevine settings remain unchanged.
---
 pkgs/by-name/qu/qutebrowser/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 7dbe642a22ff..eef51c059173 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -12,8 +12,6 @@
   libxml2,
   libxslt,
   withPdfReader ? true,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pipewire,
   qt6Packages,
   wayland,
   enableWideVine ? false,
@@ -135,7 +133,6 @@ python3.pkgs.buildPythonApplication {
 
   preFixup =
     let
-      libPath = lib.makeLibraryPath [ pipewire ];
       resourcesPath =
         if stdenv.hostPlatform.isDarwin then
           "${qt6Packages.qtwebengine}/lib/QtWebEngineCore.framework/Resources"
@@ -149,7 +146,6 @@ python3.pkgs.buildPythonApplication {
         "''${qtWrapperArgs[@]}"
         # avoid persistant warning on starup
         --set QT_STYLE_OVERRIDE Fusion
-        ${lib.optionalString pipewireSupport "--prefix LD_LIBRARY_PATH : ${libPath}"}
         ${lib.optionalString enableVulkan ''
           --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
           --set-default QSG_RHI_BACKEND vulkan
