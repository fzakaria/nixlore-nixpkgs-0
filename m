From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adbfs-rootless: drop
Date: Fri, 22 May 2026 13:07:46 +0000
Message-ID: <523025.patch.fae1155ef079@nixpkgs.nixlore.dev>
In-Reply-To: <523025@nixpkgs.nixlore.dev>
References: <523025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523025/commits/fae1155ef0799de8ca4f633f290368196ced1cc7
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adbfs-rootless/package.nix | 45 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adbfs-rootless/package.nix

diff --git a/pkgs/by-name/ad/adbfs-rootless/package.nix b/pkgs/by-name/ad/adbfs-rootless/package.nix
deleted file mode 100644
index dfd5429d72c4..000000000000
--- a/pkgs/by-name/ad/adbfs-rootless/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  fuse,
-  android-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "adbfs-rootless";
-  version = "0-unstable-2023-03-21";
-
-  src = fetchFromGitHub {
-    owner = "spion";
-    repo = "adbfs-rootless";
-    rev = "fd56381af4dc9ae2f09b904c295686871a46ed0f";
-    sha256 = "atiVjRfqvhTlm8Q+3iTNNPQiNkLIaHDLg5HZDJvpl2Q=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ fuse ];
-
-  postPatch = ''
-    # very ugly way of replacing the adb calls
-    substituteInPlace adbfs.cpp \
-      --replace-fail '"adb ' '"${android-tools}/bin/adb '
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D adbfs $out/bin/adbfs
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Mount Android phones on Linux with adb, no root required";
-    mainProgram = "adbfs";
-    inherit (finalAttrs.src.meta) homepage;
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a2d65dc3f64c..7b3043dbe700 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -277,6 +277,7 @@ mapAliases {
   abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
   acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
   adb-sync = throw "'adb-sync' has been removed. Use 'better-adb-sync' instead."; # Added 2026-09-04
+  adbfs-rootless = throw "'adbfs-rootless' has been removed, as it depends on fuse2"; # Added 2026-05-22
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
   adl = throw "'adl' has been removed as it is archived upstream"; # Added 2026-08-16
   adminer-pematon = throw "'adminer-pematon' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
