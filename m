From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servarr-ffmpeg: drop
Date: Mon, 07 Dec 2026 13:04:46 +0000
Message-ID: <598756.patch.aba16d7e78b9@nixpkgs.nixlore.dev>
In-Reply-To: <598756@nixpkgs.nixlore.dev>
References: <598756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598756/commits/aba16d7e78b9ec0e51e885d6fadaa9b4fe024c13
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servarr-ffmpeg/package.nix | 113 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 2 files changed, 1 insertion(+), 113 deletions(-)
 delete mode 100644 pkgs/by-name/se/servarr-ffmpeg/package.nix

diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
deleted file mode 100644
index 197e817f393e..000000000000
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  ffmpeg-headless,
-  fetchFromGitHub,
-  fetchpatch2,
-  lib,
-}:
-
-let
-  version = "5.1.4";
-in
-
-(ffmpeg-headless.override {
-  inherit version; # Important! This sets the ABI.
-
-  # Fetch commit hash from this repository: https://github.com/Servarr/ffmpeg-build
-  # Compare build logs to upstream logs here: https://dev.azure.com/Servarr/Servarr/_build?definitionId=15
-  source = fetchFromGitHub {
-    owner = "Servarr";
-    repo = "FFmpeg";
-    rev = "e9230b4c9027435dd402a68833f144643a3df43a";
-    hash = "sha256-oMIblMOnnYpKvYeleCZpFZURGVc3fDAlYpOJu+u7HkU=";
-  };
-
-  buildFfmpeg = false;
-  buildFfplay = false;
-  buildAvdevice = false;
-  buildAvfilter = false;
-  buildPostproc = false;
-  buildSwresample = false;
-  buildSwscale = false;
-
-  withAlsa = false;
-  withAmf = false;
-  withAom = false;
-  withAss = false;
-  withBluray = false;
-  withBzlib = false;
-  withCudaLLVM = false;
-  withCuvid = false;
-  withDrm = false;
-  withNvcodec = false;
-  withFontconfig = false;
-  withFreetype = false;
-  withFribidi = false;
-  withGnutls = false;
-  withIconv = false;
-  withLzma = false;
-  withMp3lame = false;
-  withOpencl = false;
-  withOpenjpeg = false;
-  withOpenmpt = false;
-  withOpus = false;
-  withRist = false;
-  withSoxr = false;
-  withSpeex = false;
-  withSrt = false;
-  withSsh = false;
-  withSvtav1 = false;
-  withTheora = false;
-  withV4l2 = false;
-  withVaapi = false;
-  withVidStab = false;
-  withVorbis = false;
-  withVpx = false;
-  withVulkan = false;
-  withWebp = false;
-  withX264 = false;
-  withX265 = false;
-  withXml2 = false;
-  withXvid = false;
-  withZimg = false;
-  withZlib = false;
-  withZvbi = false;
-}).overrideAttrs
-  (old: {
-    pname = "servarr-ffmpeg";
-
-    patches = old.patches ++ [
-      (fetchpatch2 {
-        name = "fix_build_failure_due_to_libjxl_version_to_new";
-        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/75b1a555a70c178a9166629e43ec2f6250219eb2";
-        hash = "sha256-+2kzfPJf5piim+DqEgDuVEEX5HLwRsxq0dWONJ4ACrU=";
-      })
-    ];
-
-    configureFlags = old.configureFlags ++ [
-      "--extra-version=Servarr"
-
-      # https://github.com/Servarr/ffmpeg-build/blob/bc29af6f0bf84bf9253d4d462611b1dc31ee688e/common.sh#L15-L45
-
-      # Disable unused functionnalities
-      "--disable-encoders"
-      "--disable-muxers"
-      "--disable-protocols"
-      "--disable-bsfs"
-
-      # FFMpeg options - enable what we need
-      "--enable-protocol=file"
-      "--enable-bsf=av1_frame_split"
-      "--enable-bsf=av1_frame_merge"
-      "--enable-bsf=av1_metadata"
-    ];
-
-    doCheck = false;
-
-    meta = {
-      inherit (old.meta) license pkgConfigModules;
-      mainProgram = "ffprobe";
-      description = "${old.meta.description} (Servarr fork)";
-      homepage = "https://github.com/Servarr/FFmpeg";
-      maintainers = with lib.maintainers; [ nyanloutre ];
-    };
-  })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 69322770da6c..86bf0f65d376 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1783,6 +1783,7 @@ mapAliases {
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
   sequoia-sqop = sequoia-sop; # Added 2026-01-23
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
+  servarr-ffmpeg = throw "servarr-ffmpeg has been removed due to lack of maintenance"; # Added 2026-12-07
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
   sgx-sdk = throw "'sgx-sdk' has been removed as it was unmaintained and broken"; # Added 2026-02-20
