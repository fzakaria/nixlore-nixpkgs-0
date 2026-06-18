From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] svt-av1-psyex: remove
Date: Thu, 18 Jun 2026 23:25:02 +0000
Message-ID: <533141.patch.42c894822754@nixpkgs.nixlore.dev>
In-Reply-To: <533141@nixpkgs.nixlore.dev>
References: <533141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533141/commits/42c8948227547c6a5d0fcfabfe7ab87f2f004247
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psyex/package.nix | 77 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/sv/svt-av1-psyex/package.nix

diff --git a/pkgs/by-name/sv/svt-av1-psyex/package.nix b/pkgs/by-name/sv/svt-av1-psyex/package.nix
deleted file mode 100644
index ebfb5017611b..000000000000
--- a/pkgs/by-name/sv/svt-av1-psyex/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  yasm,
-  cpuinfo,
-  libdovi,
-  hdr10plus,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "svt-av1-psyex";
-  version = "3.0.2-B";
-
-  src = fetchFromGitHub {
-    owner = "BlueSwordM";
-    repo = "svt-av1-psyex";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-klfrbow8UtpIPwIgt8tK7FP7Jp6In9nxfOZrdi1PsHo=";
-  };
-
-  cmakeBuildType = "Release";
-
-  cmakeFlags =
-    lib.mapAttrsToList
-      (
-        n: v:
-        lib.cmakeOptionType (builtins.typeOf v) n (
-          if builtins.isBool v then lib.boolToString v else toString v
-        )
-      )
-      {
-        LIBDOVI_FOUND = true;
-        LIBHDR10PLUS_RS_FOUND = true;
-      };
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    yasm
-  ];
-
-  buildInputs = [
-    libdovi
-    hdr10plus
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    cpuinfo
-  ];
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
-
-  meta = {
-    homepage = "https://github.com/BlueSwordM/svt-av1-psyex";
-    description = "Scalable Video Technology AV1 Encoder and Decoder";
-
-    longDescription = ''
-      SVT-AV1-PSYEX is the Scalable Video Technology for AV1 (SVT-AV1 Encoder and Decoder)
-      with perceptual enhancements for psychovisually optimal AV1 encoding.
-      The goal is to create the best encoding implementation for perceptual quality with AV1.
-    '';
-
-    license = with lib.licenses; [
-      aom
-      bsd3
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      johnrtitor
-      ccicnce113424
-    ];
-    mainProgram = "SvtAv1EncApp";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6845ce9ff612..e05bc268b4d8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2128,6 +2128,7 @@ mapAliases {
   svnfs = throw "'svnfs' has been removed as it was unmaintained upstream"; # Added 2026-06-01
   svox = warnAlias "'svox' has been renamed to/replaced by 'picotts'" picotts; # Added 2026-03-04
   svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
+  svt-av1-psyex = throw "'svt-av1-psyex' has been removed. Upstream suggests 'svt-av1-hdr' instead"; # Converted to throw 2026-06-23
   swagger-cli = throw "'swagger-cli' has been removed as it is broken and unmaintained. Upstream suggests using 'redocly' instead"; # Added 2026-04-23
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
