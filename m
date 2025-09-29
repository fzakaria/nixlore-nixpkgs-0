From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] progress
Date: Mon, 29 Sep 2025 22:06:47 +0000
Message-ID: <447317.patch.b943ee32a7ac@nixpkgs.nixlore.dev>
In-Reply-To: <447317@nixpkgs.nixlore.dev>
References: <447317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447317/commits/b943ee32a7ac27f215cbdb2a6fbaafe3811f63a0
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts-mod-vault/default.nix | 12 ++++++++
 pkgs/by-name/tt/tts-mod-vault/package.nix | 37 +++++++++++++++++++----
 2 files changed, 43 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/tt/tts-mod-vault/default.nix

diff --git a/pkgs/by-name/tt/tts-mod-vault/default.nix b/pkgs/by-name/tt/tts-mod-vault/default.nix
new file mode 100644
index 000000000000..a629a7fc54bd
--- /dev/null
+++ b/pkgs/by-name/tt/tts-mod-vault/default.nix
@@ -0,0 +1,12 @@
+# default.nix
+
+let
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
+  pkgs = import nixpkgs {
+    config = { };
+    overlays = [ ];
+  };
+in
+{
+  tts-mod-vault = pkgs.callPackage ./package.nix { };
+}
diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
index 157127f99b4f..8eb8d8f683ee 100644
--- a/pkgs/by-name/tt/tts-mod-vault/package.nix
+++ b/pkgs/by-name/tt/tts-mod-vault/package.nix
@@ -2,18 +2,43 @@
 {
   lib,
   stdenv,
-  libbar,
+  cmake,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "tts-mod-vault";
-  version = "v1.3.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
-    owner = "ryanbinns";
+
+    owner = "markomijic";
     repo = "TTS-Mod-Vault";
-    rev = "v1.3.0";
-    sha256 = "0vdkjlvjc5psyb0pg7080m1p1jy3y3aqhvjywfh9fm5j0zhkwfq5";
+    rev = "v${version}";
+    hash = "sha256-BTs+4QeyVJeg415uiNXww8twQwUInHfB8voWJjeVs20=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  configurePhase = {
+
+  };
+
+  buildPhase = {
+
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tts-mod-vault $out/bin
+  '';
+
+  meta = with lib; {
+    description = "TTS Mod Vault is a cross-platform mod backup tool for your Tabletop Simulator mods, saves and saved objects on Windows, Linux, and macOS.";
+    homepage = "https://github.com/markomijic/TTS-Mod-Vault";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "TTS-Mod-Vault";
+    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ esch ];
   };
 }
