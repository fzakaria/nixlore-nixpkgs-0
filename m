From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adb-sync: drop
Date: Fri, 04 Sep 2026 08:56:36 +0000
Message-ID: <559809.patch.0c766dea176c@nixpkgs.nixlore.dev>
In-Reply-To: <559809@nixpkgs.nixlore.dev>
References: <559809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559809/commits/0c766dea176ce5fbaf3a7b16e308643559c23a6e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream deprecated it in favor of better-adb-sync: https://github.com/google/adb-sync
---
 pkgs/by-name/ad/adb-sync/package.nix | 58 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adb-sync/package.nix

diff --git a/pkgs/by-name/ad/adb-sync/package.nix b/pkgs/by-name/ad/adb-sync/package.nix
deleted file mode 100644
index be283bd55817..000000000000
--- a/pkgs/by-name/ad/adb-sync/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  makeWrapper,
-  socat,
-  go-mtpfs,
-  adbfs-rootless,
-  androidenv,
-}:
-
-stdenv.mkDerivation {
-  pname = "adb-sync-unstable";
-  version = "2019-01-01";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "adb-sync";
-    rev = "fb7c549753de7a5579ed3400dd9f8ac71f7bf1b1";
-    sha256 = "1kfpdqs8lmnh144jcm1qmfnmigzrbrz5lvwvqqb7021b2jlf69cl";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
-
-  dontBuild = true;
-
-  installPhase =
-    let
-      dependencies = lib.makeBinPath [
-        androidenv.androidPkgs.platform-tools
-        socat
-        go-mtpfs
-        adbfs-rootless
-      ];
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp adb-{sync,channel} $out/bin
-
-      wrapProgram $out/bin/adb-sync --suffix PATH : "${dependencies}"
-      wrapProgram $out/bin/adb-channel --suffix PATH : "${dependencies}"
-
-      runHook postInstall
-    '';
-
-  meta = {
-    description = "Tool to synchronise files between a PC and an Android devices using ADB (Android Debug Bridge)";
-    homepage = "https://github.com/google/adb-sync";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    hydraPlatforms = [ ];
-    maintainers = with lib.maintainers; [ scolobb ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..c01840aea6cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -272,6 +272,7 @@ mapAliases {
   abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
   abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
   acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
+  adb-sync = throw "'adb-sync' has been removed. Use 'better-adb-sync' instead."; # Added 2026-09-04
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
   adl = throw "'adl' has been removed as it is archived upstream"; # Added 2026-08-16
   adminer-pematon = throw "'adminer-pematon' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
