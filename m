From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goldberg-emu: migrate to by-name
Date: Fri, 03 Apr 2026 13:34:47 +0000
Message-ID: <506306.patch.2ffdaae9b442@nixpkgs.nixlore.dev>
In-Reply-To: <506306@nixpkgs.nixlore.dev>
References: <506306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506306/commits/2ffdaae9b44232ac92ee625652e0214231b2d877
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/goldberg-emu/default.nix        | 59 ------------------
 .../dont-install-unsupported.patch            | 34 -----------
 .../dont-install-unsupported.patch            | 34 +++++++++++
 pkgs/by-name/go/goldberg-emu/package.nix      | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 95 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/emulators/goldberg-emu/default.nix
 delete mode 100644 pkgs/applications/emulators/goldberg-emu/dont-install-unsupported.patch
 create mode 100644 pkgs/by-name/go/goldberg-emu/dont-install-unsupported.patch
 create mode 100644 pkgs/by-name/go/goldberg-emu/package.nix

diff --git a/pkgs/applications/emulators/goldberg-emu/default.nix b/pkgs/applications/emulators/goldberg-emu/default.nix
deleted file mode 100644
index 99e21b7302ac..000000000000
--- a/pkgs/applications/emulators/goldberg-emu/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  protobuf,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "goldberg-emu";
-  version = "0.2.5";
-
-  src = fetchFromGitLab {
-    owner = "mr_goldberg";
-    repo = "goldberg_emulator";
-    rev = finalAttrs.version;
-    hash = "sha256-goOgMNjtDmIKOAv9sZwnPOY0WqTN90LFJ5iEp3Vkzog=";
-  };
-
-  # It attempts to install windows-only libraries which we never build
-  patches = [ ./dont-install-unsupported.patch ];
-
-  postPatch = ''
-    # Fix gcc-13 build failure due to missing <string> include.
-    sed -e '1i #include <string>' -i dll/settings.h
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ protobuf ];
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/goldberg"
-  ];
-
-  preFixup = ''
-    mkdir -p $out/{bin,lib}
-    chmod +x $out/share/goldberg/tools/find_interfaces.sh
-
-    ln -s $out/share/goldberg/libsteam_api.so $out/lib
-    ln -s $out/share/goldberg/lobby_connect/lobby_connect $out/bin
-    ln -s $out/share/goldberg/tools/generate_interfaces_file $out/bin
-    ln -s $out/share/goldberg/tools/find_interfaces.sh $out/bin/find_interfaces
-  '';
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://gitlab.com/Mr_Goldberg/goldberg_emulator";
-    changelog = "https://gitlab.com/Mr_Goldberg/goldberg_emulator/-/releases";
-    description = "Program that emulates steam online features";
-    longDescription = ''
-      Steam emulator that emulates steam online features. Lets you play games that
-      use the steam multiplayer apis on a LAN without steam or an internet connection.
-    '';
-    mainProgram = "lobby_connect";
-    license = lib.licenses.lgpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/applications/emulators/goldberg-emu/dont-install-unsupported.patch b/pkgs/applications/emulators/goldberg-emu/dont-install-unsupported.patch
deleted file mode 100644
index 7dba7e25b970..000000000000
--- a/pkgs/applications/emulators/goldberg-emu/dont-install-unsupported.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index abaace2..5e3465c 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -182,10 +182,10 @@ if(WIN32)
-     RUNTIME DESTINATION ./
-   )
- else()
--	install(TARGETS
--    ${LIB_STEAMCLIENT}
--    LIBRARY DESTINATION ./
--  )
-+    #    install(TARGETS
-+    #${LIB_STEAMCLIENT}
-+    #LIBRARY DESTINATION ./
-+    #)
- endif()
- 
- if(NOT WIN32)
-@@ -220,10 +220,10 @@ if(WIN32)
-     RUNTIME DESTINATION ./
-   )
- else()
--	install(TARGETS
--    ${LIB_STEAMNETWORKINGSOCKETS}
--    LIBRARY DESTINATION ./
--  )
-+    #	install(TARGETS
-+    #    ${LIB_STEAMNETWORKINGSOCKETS}
-+    #    LIBRARY DESTINATION ./
-+    #  )
- endif()
- 
- if(NOT WIN32)
diff --git a/pkgs/by-name/go/goldberg-emu/dont-install-unsupported.patch b/pkgs/by-name/go/goldberg-emu/dont-install-unsupported.patch
new file mode 100644
index 000000000000..7dba7e25b970
--- /dev/null
+++ b/pkgs/by-name/go/goldberg-emu/dont-install-unsupported.patch
@@ -0,0 +1,34 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index abaace2..5e3465c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -182,10 +182,10 @@ if(WIN32)
+     RUNTIME DESTINATION ./
+   )
+ else()
+-	install(TARGETS
+-    ${LIB_STEAMCLIENT}
+-    LIBRARY DESTINATION ./
+-  )
++    #    install(TARGETS
++    #${LIB_STEAMCLIENT}
++    #LIBRARY DESTINATION ./
++    #)
+ endif()
+ 
+ if(NOT WIN32)
+@@ -220,10 +220,10 @@ if(WIN32)
+     RUNTIME DESTINATION ./
+   )
+ else()
+-	install(TARGETS
+-    ${LIB_STEAMNETWORKINGSOCKETS}
+-    LIBRARY DESTINATION ./
+-  )
++    #	install(TARGETS
++    #    ${LIB_STEAMNETWORKINGSOCKETS}
++    #    LIBRARY DESTINATION ./
++    #  )
+ endif()
+ 
+ if(NOT WIN32)
diff --git a/pkgs/by-name/go/goldberg-emu/package.nix b/pkgs/by-name/go/goldberg-emu/package.nix
new file mode 100644
index 000000000000..3fce293aa86f
--- /dev/null
+++ b/pkgs/by-name/go/goldberg-emu/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  protobuf_21,
+}:
+let
+  protobuf = protobuf_21;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goldberg-emu";
+  version = "0.2.5";
+
+  src = fetchFromGitLab {
+    owner = "mr_goldberg";
+    repo = "goldberg_emulator";
+    rev = finalAttrs.version;
+    hash = "sha256-goOgMNjtDmIKOAv9sZwnPOY0WqTN90LFJ5iEp3Vkzog=";
+  };
+
+  # It attempts to install windows-only libraries which we never build
+  patches = [ ./dont-install-unsupported.patch ];
+
+  postPatch = ''
+    # Fix gcc-13 build failure due to missing <string> include.
+    sed -e '1i #include <string>' -i dll/settings.h
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ protobuf ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/goldberg"
+  ];
+
+  preFixup = ''
+    mkdir -p $out/{bin,lib}
+    chmod +x $out/share/goldberg/tools/find_interfaces.sh
+
+    ln -s $out/share/goldberg/libsteam_api.so $out/lib
+    ln -s $out/share/goldberg/lobby_connect/lobby_connect $out/bin
+    ln -s $out/share/goldberg/tools/generate_interfaces_file $out/bin
+    ln -s $out/share/goldberg/tools/find_interfaces.sh $out/bin/find_interfaces
+  '';
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://gitlab.com/Mr_Goldberg/goldberg_emulator";
+    changelog = "https://gitlab.com/Mr_Goldberg/goldberg_emulator/-/releases";
+    description = "Program that emulates steam online features";
+    longDescription = ''
+      Steam emulator that emulates steam online features. Lets you play games that
+      use the steam multiplayer apis on a LAN without steam or an internet connection.
+    '';
+    mainProgram = "lobby_connect";
+    license = lib.licenses.lgpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 033bc0eac052..a9c5d8c8c820 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1255,10 +1255,6 @@ with pkgs;
 
   gcdemu = callPackage ../applications/emulators/cdemu/gui.nix { };
 
-  goldberg-emu = callPackage ../applications/emulators/goldberg-emu {
-    protobuf = protobuf_21;
-  };
-
   image-analyzer = callPackage ../applications/emulators/cdemu/analyzer.nix { };
 
   kega-fusion = pkgsi686Linux.callPackage ../applications/emulators/kega-fusion { };
