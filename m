From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] libmt32emu: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:38 +0000
Message-ID: <453254.patch.6697b0592656@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/6697b05926566fc88ae8365549c5354e7128c07c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/munt/libmt32emu.nix | 46 ---------------------
 pkgs/by-name/li/libmt32emu/package.nix      | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/audio/munt/libmt32emu.nix
 create mode 100644 pkgs/by-name/li/libmt32emu/package.nix

diff --git a/pkgs/applications/audio/munt/libmt32emu.nix b/pkgs/applications/audio/munt/libmt32emu.nix
deleted file mode 100644
index 6d42712f4c8c..000000000000
--- a/pkgs/applications/audio/munt/libmt32emu.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libmt32emu";
-  version = "2.7.2";
-
-  src = fetchFromGitHub {
-    owner = "munt";
-    repo = "munt";
-    rev = "${pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-wXIvdGoup/AOQggkeXvtbi3pXhyKUKWmyt/ZbGzufds=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = [
-    "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
-    "-Dmunt_WITH_MT32EMU_QT=OFF"
-  ];
-
-  postFixup = ''
-    substituteInPlace "$dev"/lib/pkgconfig/mt32emu.pc \
-      --replace '=''${exec_prefix}//' '=/' \
-      --replace "$dev/$dev/" "$dev/"
-  '';
-
-  meta = with lib; {
-    homepage = "https://munt.sourceforge.net/";
-    description = "Library to emulate Roland MT-32, CM-32L, CM-64 and LAPC-I devices";
-    license = with licenses; [ lgpl21Plus ];
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.unix; # Not tested on ReactOS yet :)
-  };
-}
diff --git a/pkgs/by-name/li/libmt32emu/package.nix b/pkgs/by-name/li/libmt32emu/package.nix
new file mode 100644
index 000000000000..e01401581474
--- /dev/null
+++ b/pkgs/by-name/li/libmt32emu/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmt32emu";
+  version = "2.7.2";
+
+  src = fetchFromGitHub {
+    owner = "munt";
+    repo = "munt";
+    tag = "libmt32emu_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-wXIvdGoup/AOQggkeXvtbi3pXhyKUKWmyt/ZbGzufds=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
+    "-Dmunt_WITH_MT32EMU_QT=OFF"
+  ];
+
+  postFixup = ''
+    substituteInPlace "$dev"/lib/pkgconfig/mt32emu.pc \
+      --replace '=''${exec_prefix}//' '=/' \
+      --replace "$dev/$dev/" "$dev/"
+  '';
+
+  meta = {
+    homepage = "https://munt.sourceforge.net/";
+    description = "Library to emulate Roland MT-32, CM-32L, CM-64 and LAPC-I devices";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.unix; # Not tested on ReactOS yet :)
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb44eb97812c..8abee87bb687 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11407,8 +11407,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  libmt32emu = callPackage ../applications/audio/munt/libmt32emu.nix { };
-
   mt32emu-qt = libsForQt5.callPackage ../applications/audio/munt/mt32emu-qt.nix { };
 
   mt32emu-smf2wav = callPackage ../applications/audio/munt/mt32emu-smf2wav.nix { };
