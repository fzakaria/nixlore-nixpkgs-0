From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2507.1 -> 2508.1
Date: Sat, 09 Aug 2025 19:33:12 +0000
Message-ID: <431921.c3172054721@nixpkgs.nixlore.dev>
In-Reply-To: <431921@nixpkgs.nixlore.dev>
References: <431921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431921#issuecomment-3172054721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion**: Drop the qt5 dependency and use qt6

From `Source/Tools/CMakeLists.txt`
``` cmake
if (NOT MINGW_BUILD)
  if (BUILD_FEXCONFIG)
    find_package(Qt6 COMPONENTS Qml Quick Widgets QUIET)
    if (NOT Qt6_FOUND)
      find_package(Qt5 COMPONENTS Qml Quick Widgets REQUIRED)
    endif()
```

Diff for change:
``` diff
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 4e77947df224..017f97862e8b 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -5,7 +5,7 @@
   cmake,
   ninja,
   pkg-config,
-  qt5,
+  qt6,
   python3,
   nix-update-script,
   xxHash,
@@ -53,7 +53,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
     llvmPackages.bintools

     (python3.withPackages (
@@ -69,13 +69,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xxHash
     fmt
-  ]
-  ++ (with qt5; [
-    qtbase
-    qtdeclarative
-    qtquickcontrols
-    qtquickcontrols2
-  ]);
+    qt6.qt5compat
+  ];

   cmakeFlags = [
     (lib.cmakeFeature "USE_LINKER" "lld")

```
