From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] youtube-dl: drop
Date: Sat, 14 Nov 2026 08:30:30 +0000
Message-ID: <588018.patch.c5ffe5300f3d@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/c5ffe5300f3d040140d9dfb32d8240a68c1be66f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This not building anymore and is no longer maintained in nixpkgs
---
 .../python-modules/youtube-dl/default.nix     | 119 ------------------
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 -
 pkgs/top-level/python-aliases.nix             |   2 +
 pkgs/top-level/python-packages.nix            |   4 -
 5 files changed, 4 insertions(+), 127 deletions(-)
 delete mode 100644 pkgs/development/python-modules/youtube-dl/default.nix

diff --git a/pkgs/development/python-modules/youtube-dl/default.nix b/pkgs/development/python-modules/youtube-dl/default.nix
deleted file mode 100644
index 69c8e6b946f4..000000000000
--- a/pkgs/development/python-modules/youtube-dl/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchpatch,
-  buildPythonPackage,
-  zip,
-  ffmpeg,
-  rtmpdump,
-  atomicparsley,
-  pycryptodome,
-  pandoc,
-  # Pandoc is required to build the package's man page. Release tarballs contain a
-  # formatted man page already, though, it will still be installed. We keep the
-  # manpage argument in place in case someone wants to use this derivation to
-  # build a Git version of the tool that doesn't have the formatted man page
-  # included.
-  generateManPage ? false,
-  ffmpegSupport ? true,
-  rtmpSupport ? true,
-  hlsEncryptedSupport ? true,
-  installShellFiles,
-  makeWrapper,
-}:
-
-buildPythonPackage rec {
-
-  pname = "youtube-dl";
-  # The websites youtube-dl deals with are a very moving target. That means that
-  # downloads break constantly. Because of that, updates should always be backported
-  # to the latest stable release.
-  version = "2021.12.17";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://yt-dl.org/downloads/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-nzuZyLd4RVFltFJfIVBehsf/Vl86wxnhlzPYEBlBNd8=";
-  };
-
-  patches = [
-    # Fixes throttling on youtube.com by decoding a "n-parameter". Without the patch
-    # downloads are capped at about 80KiB/s. See, e.g.,
-    #
-    #   https://github.com/ytdl-org/youtube-dl/issues/29326
-    #
-    # The patch comes from PR https://github.com/ytdl-org/youtube-dl/pull/30184#issuecomment-1025261055
-    # plus follow-up (1e677567) from https://github.com/ytdl-org/youtube-dl/pull/30582
-    (fetchpatch {
-      name = "fix-youtube-dl-speed.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/compare/57044eacebc6f2f3cd83c345e1b6e659a22e4773...1e677567cd083d43f55daef0cc74e5fa24575ae3.diff";
-      hash = "sha256-+RKN6UgNl4WiFqeAnNLffjTC/JCigwtE7+VkYPiQQIc=";
-    })
-    # The above patch may fail to decode the n-parameter (if, say, YouTube is updated). Failure to decode
-    # it blocks the download instead of falling back to the throttled version. The patch below implements
-    # better fallback behaviour.
-    (fetchpatch {
-      name = "avoid-crashing-if-nsig-decode-fails.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/commit/41f0043983c831b7c0c3614340d2f66ec153087b.diff";
-      hash = "sha256-a72gWhBXCLjuBBD36PpZ5F/AHBdiBv4W8Wf9g4P/aBY=";
-    })
-    # YouTube changed the n-parameter format in April 2022, so decoder updates are required.
-    (fetchpatch {
-      name = "fix-n-descrambling.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/commit/a0068bd6bec16008bda7a39caecccbf84881c603.diff";
-      hash = "sha256-tSuEns4jputa2nOOo6JsFXpK3hvJ/+z1/ymcLsd3A6w=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-  buildInputs = [ zip ] ++ lib.optional generateManPage pandoc;
-  propagatedBuildInputs = lib.optional hlsEncryptedSupport pycryptodome;
-
-  # Ensure these utilities are available in $PATH:
-  # - ffmpeg: post-processing & transcoding support
-  # - rtmpdump: download files over RTMP
-  # - atomicparsley: embedding thumbnails
-  makeWrapperArgs =
-    let
-      packagesToBinPath = [
-        atomicparsley
-      ]
-      ++ lib.optional ffmpegSupport ffmpeg
-      ++ lib.optional rtmpSupport rtmpdump;
-    in
-    [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];
-
-  setupPyBuildFlags = [
-    "build_lazy_extractors"
-  ];
-
-  postInstall = ''
-    installShellCompletion youtube-dl.zsh
-  '';
-
-  # Requires network
-  doCheck = false;
-
-  meta = {
-    homepage = "https://ytdl-org.github.io/youtube-dl/";
-    description = "Command-line tool to download videos from YouTube.com and other sites";
-    longDescription = ''
-      youtube-dl is a small, Python-based command-line program to download
-      videos from YouTube.com and a few more sites.  youtube-dl is released to
-      the public domain, which means you can modify it, redistribute it or use
-      it however you like.
-    '';
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [
-      fpletz
-    ];
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "youtube-dl";
-    knownVulnerabilities = [
-      "youtube-dl is unmaintained, migrate to yt-dlp, if possible"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 869b8357cc14..125f2b2459c4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3329,6 +3329,8 @@ mapAliases {
   yojimbo = throw "'yojimbo' has been removed as it used an EOL TLS library and was broken."; # Added 2026-05-06
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
   you-have-mail-cli = throw "'you-have-mail-cli' has been removed because it has been archived upstream on 2025-09-15"; # Added 2026-10-25
+  youtube-dl = throw "'youtube-dl' has been removed due to lack of maintenace, use `yt-dlp` instead"; # Added 2026-11-14
+  youtube-dl-light = throw "'youtube-dl' has been removed due to lack of maintenace, use `yt-dlp-light` instead"; # Added 2026-11-14
   youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c1ba0dd9745..39785bc15551 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9020,10 +9020,6 @@ with pkgs;
 
   ydiff = with python3.pkgs; toPythonApplication ydiff;
 
-  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
-
-  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
-
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
     ffmpegSupport = false;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2f9d998e74f6..4f259895180b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -878,6 +878,8 @@ mapAliases {
   y-py = throw "'y-py' has been removed as it was archived upstream; consider using 'pycrdt' instead"; # Added 2026-01-21
   Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29
   yasi = throw "'yasi' has been removed as it is unmaintained upstream"; # Added 2026-01-31
+  youtube-dl = throw "'youtube-dl' has been removed due to lack of maintenace, use `yt-dlp` instead"; # Added 2026-11-14
+  youtube-dl-light = throw "'youtube-dl' has been removed due to lack of maintenace, use `yt-dlp-light` instead"; # Added 2026-11-14
   ypy-websocket = throw "'ypy-websocket' has been removed as it was archived upstream; consider using 'pycrdt-websocket' instead"; # Added 2026-01-21
   z3 = throw "'z3' has been renamed to/replaced by 'z3-solver'"; # Converted to throw 2025-10-29
   zadnegoale = throw "'zadnegoale' has been removed because it was archived upstream"; # Added 2026-07-23
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5485e4e79248..aea4dc37ffa5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23281,10 +23281,6 @@ self: super: with self; {
 
   youtokentome = callPackage ../development/python-modules/youtokentome { };
 
-  youtube-dl = callPackage ../development/python-modules/youtube-dl { };
-
-  youtube-dl-light = callPackage ../development/python-modules/youtube-dl { ffmpegSupport = false; };
-
   youtube-search = callPackage ../development/python-modules/youtube-search { };
 
   youtube-search-python = callPackage ../development/python-modules/youtube-search-python { };
