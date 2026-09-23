From: "David Mkhitaryan" <d.mkhitaryan@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: fix darwin build
Date: Wed, 23 Sep 2026 15:47:27 +0000
Message-ID: <566242.patch.8ec7264e4696@nixpkgs.nixlore.dev>
In-Reply-To: <566242@nixpkgs.nixlore.dev>
References: <566242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566242/commits/8ec7264e4696ffc39428232137f4716efcdc6a06
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix      |  7 +++++--
 pkgs/by-name/az/azahar/quartzcore.patch | 14 ++++++++++++++
 2 files changed, 19 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/az/azahar/quartzcore.patch

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 9533a1780891..6fc81dfe4717 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XAj2T9sPHFzhUpOl9x2fmeEDmrNtMkbyrNfqyi1D/SY=";
   };
 
+  patches = [ ./quartzcore.patch ];
+
   strictDeps = true;
   nativeBuildInputs = [
     cmake
@@ -157,9 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "DISABLE_SYSTEM_SPIRV_HEADERS" true)
     (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
     (cmakeBool "ENABLE_CUBEB" enableCubeb)
-    (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
+    (cmakeBool "ENABLE_DISCORD_RPC" useDiscordRichPresence)
     (cmakeBool "ENABLE_SSE42" enableSSE42)
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin (cmakeBool "USE_SYSTEM_MOLTENVK" true);
 
   installPhase = optionalString stdenv.hostPlatform.isDarwin ''
     runHook preInstall
diff --git a/pkgs/by-name/az/azahar/quartzcore.patch b/pkgs/by-name/az/azahar/quartzcore.patch
new file mode 100644
index 000000000000..63b0dedf63e5
--- /dev/null
+++ b/pkgs/by-name/az/azahar/quartzcore.patch
@@ -0,0 +1,14 @@
+index 91d8e1353..0aa40f5ef 100644
+--- a/src/citra_qt/CMakeLists.txt
++++ b/src/citra_qt/CMakeLists.txt
+@@ -323,7 +323,8 @@ if (NOT WIN32)
+ endif()
+ 
+ if (APPLE)
+-    target_link_libraries(citra_qt PRIVATE Qt6::QDarwinCameraPermissionPlugin)
++    find_library(QUARTZCORE_LIBRARY QuartzCore REQUIRED)
++    target_link_libraries(citra_qt PRIVATE Qt6::QDarwinCameraPermissionPlugin ${QUARTZCORE_LIBRARY})
+ elseif (UNIX)
+     target_link_libraries(citra_qt PRIVATE Qt6::DBus gamemode)
+ endif()
+
