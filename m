From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata: drop
Date: Mon, 25 Aug 2025 02:15:44 +0000
Message-ID: <436641.patch.8bbf07e0b802@nixpkgs.nixlore.dev>
In-Reply-To: <436641@nixpkgs.nixlore.dev>
References: <436641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436641/commits/8bbf07e0b802a0257be09e3adb20268fb5de0607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed. It has no maintainer, the upstream project has not been updated for a half year, and it is difficult to maintain. It should be removed.
---
 pkgs/by-name/me/metadata/package.nix | 62 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/me/metadata/package.nix

diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
deleted file mode 100644
index be00516bcb27..000000000000
--- a/pkgs/by-name/me/metadata/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  ffmpeg,
-  rustPlatform,
-  glib,
-  installShellFiles,
-  asciidoc,
-  versionCheckHook,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "metadata";
-  version = "0.1.10";
-
-  src = fetchFromGitHub {
-    owner = "zmwangx";
-    repo = "metadata";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-wZ1wLygPFBFZsSYJGxNzYV+mXtbN68GY3nMYDFHPZHo=";
-  };
-
-  cargoHash = "sha256-pWekXsjAhK4wyjf95nZO+Wj9PcH87D8vYsRFAE/w/sw=";
-
-  nativeBuildInputs = [
-    pkg-config
-    asciidoc
-    installShellFiles
-    rustPlatform.bindgenHook
-  ];
-
-  postBuild = ''
-    a2x --doctype manpage --format manpage man/metadata.1.adoc
-  '';
-  postInstall = ''
-    installManPage man/metadata.1
-  '';
-
-  buildInputs = [
-    ffmpeg
-    glib
-  ];
-
-  env.FFMPEG_DIR = ffmpeg.dev;
-
-  checkFlags = [
-    # "AAC (HE-AAC v2)" is reported as "AAC (LC)" in newer ffmpeg
-    # https://github.com/zmwangx/metadata/issues/13
-    "--skip=aac_he_aac"
-  ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Media metadata parser and formatter designed for human consumption, powered by FFmpeg";
-    maintainers = with lib.maintainers; [ ];
-    license = lib.licenses.mit;
-    homepage = "https://github.com/zmwangx/metadata";
-    mainProgram = "metadata";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..993b48a4fe9a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1531,6 +1531,7 @@ mapAliases {
   memorymappingHook = throw "memorymapping has been removed, as it was only useful on old macOS versions that are no longer supported"; # Added 2024-10-05
   memstream = throw "memstream has been removed, as it was only useful on old macOS versions that are no longer supported"; # Added 2024-10-05
   memstreamHook = throw "memstream has been removed, as it was only useful on old macOS versions that are no longer supported"; # Added 2024-10-05
+  metadata = throw "metadata has been removed, as it was broken"; # Added 2025-08-25
   mhwaveedit = throw "'mkwaveedit' has been removed due to lack of maintenance upstream. Consider using 'audacity' or 'tenacity' instead";
   microcodeAmd = microcode-amd; # Added 2024-09-08
   microcodeIntel = microcode-intel; # Added 2024-09-08
