From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svt-av1-psy: move to an active fork svt-av1-psyex
Date: Sat, 10 Jan 2026 04:08:38 +0000
Message-ID: <478629.patch.a9c61861062f@nixpkgs.nixlore.dev>
In-Reply-To: <478629@nixpkgs.nixlore.dev>
References: <478629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478629/commits/a9c61861062f6a0220cb1171d06be5ad2f5c73e7
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix   | 77 -----------------------
 pkgs/by-name/sv/svt-av1-psyex/package.nix | 74 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 75 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/sv/svt-av1-psy/package.nix
 create mode 100644 pkgs/by-name/sv/svt-av1-psyex/package.nix

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
deleted file mode 100644
index c722b55ecd78..000000000000
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  nasm,
-  cpuinfo,
-  libdovi,
-  hdr10plus,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "svt-av1-psy";
-  version = "3.0.2-unstable-2025-04-21";
-
-  src = fetchFromGitHub {
-    owner = "psy-ex";
-    repo = "svt-av1-psy";
-    rev = "3745419c40267d294202b52f48f069aff56cdb78";
-    hash = "sha256-iAw2FiEsBGB4giWqzo1EJZok26WSlq7brq9kJubnkAQ=";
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
-    nasm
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
-  passthru.updateScript = unstableGitUpdater {
-    branch = "master";
-    tagPrefix = "v";
-  };
-
-  meta = {
-    homepage = "https://github.com/psy-ex/svt-av1-psy";
-    description = "Scalable Video Technology AV1 Encoder and Decoder";
-
-    longDescription = ''
-      SVT-AV1-PSY is the Scalable Video Technology for AV1 (SVT-AV1 Encoder and Decoder)
-      with perceptual enhancements for psychovisually optimal AV1 encoding.
-      The goal is to create the best encoding implementation for perceptual quality with AV1.
-    '';
-
-    license = with lib.licenses; [
-      aom
-      bsd3
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ johnrtitor ];
-    mainProgram = "SvtAv1EncApp";
-  };
-})
diff --git a/pkgs/by-name/sv/svt-av1-psyex/package.nix b/pkgs/by-name/sv/svt-av1-psyex/package.nix
new file mode 100644
index 000000000000..3413c143ceaf
--- /dev/null
+++ b/pkgs/by-name/sv/svt-av1-psyex/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  yasm,
+  cpuinfo,
+  libdovi,
+  hdr10plus,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "svt-av1-psyex";
+  version = "3.0.2-B";
+
+  src = fetchFromGitHub {
+    owner = "BlueSwordM";
+    repo = "svt-av1-psyex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-klfrbow8UtpIPwIgt8tK7FP7Jp6In9nxfOZrdi1PsHo=";
+  };
+
+  cmakeBuildType = "Release";
+
+  cmakeFlags =
+    lib.mapAttrsToList
+      (
+        n: v:
+        lib.cmakeOptionType (builtins.typeOf v) n (
+          if builtins.isBool v then lib.boolToString v else toString v
+        )
+      )
+      {
+        LIBDOVI_FOUND = true;
+        LIBHDR10PLUS_RS_FOUND = true;
+      };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    yasm
+  ];
+
+  buildInputs = [
+    libdovi
+    hdr10plus
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    cpuinfo
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    homepage = "https://github.com/BlueSwordM/svt-av1-psyex";
+    description = "Scalable Video Technology AV1 Encoder and Decoder";
+
+    longDescription = ''
+      SVT-AV1-PSYEX is the Scalable Video Technology for AV1 (SVT-AV1 Encoder and Decoder)
+      with perceptual enhancements for psychovisually optimal AV1 encoding.
+      The goal is to create the best encoding implementation for perceptual quality with AV1.
+    '';
+
+    license = with lib.licenses; [
+      aom
+      bsd3
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    mainProgram = "SvtAv1EncApp";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4f5aad043eb..2e832d65c020 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1582,6 +1582,7 @@ mapAliases {
   sumalibs = throw "'sumalibs' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumatra = throw "'sumatra' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
   sumneko-lua-language-server = throw "'sumneko-lua-language-server' has been renamed to/replaced by 'lua-language-server'"; # Converted to throw 2025-10-27
+  svt-av1-psy = warnAlias "'svt-av1-psy' has been replaced by 'svt-av1-psyex'" svt-av1-psyex; # Added 2026-01-10
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
   swiPrologWithGui = throw "'swiPrologWithGui' has been renamed to/replaced by 'swi-prolog-gui'"; # Converted to throw 2025-10-27
