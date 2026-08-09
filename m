From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] ahoviewer: drop
Date: Sun, 09 Aug 2026 15:06:46 +0000
Message-ID: <550819.patch.233fa5ec76fc@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/233fa5ec76fca2e3c99cfa251c09a748cc5f1edc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2 and the last upstream (beta)
release was in 2021.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814

Closes https://github.com/NixOS/nixpkgs/issues/353067
---
 pkgs/by-name/ah/ahoviewer/package.nix | 79 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/ah/ahoviewer/package.nix

diff --git a/pkgs/by-name/ah/ahoviewer/package.nix b/pkgs/by-name/ah/ahoviewer/package.nix
deleted file mode 100644
index 4b46fe0a4510..000000000000
--- a/pkgs/by-name/ah/ahoviewer/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libconfig,
-  gtkmm2,
-  glibmm,
-  libxml2,
-  libsecret,
-  curl,
-  libzip,
-  librsvg,
-  gst_all_1,
-  autoreconfHook,
-  makeWrapper,
-  useUnrar ? config.ahoviewer.useUnrar or false,
-  unrar,
-}:
-
-assert useUnrar -> unrar != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ahoviewer";
-  version = "1.6.5";
-
-  src = fetchFromGitHub {
-    owner = "ahodesuka";
-    repo = "ahoviewer";
-    tag = finalAttrs.version;
-    sha256 = "1avdl4qcpznvf3s2id5qi1vnzy4wgh6vxpnrz777a1s4iydxpcd8";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    makeWrapper
-  ];
-  buildInputs = [
-    glibmm
-    libconfig
-    gtkmm2
-    glibmm
-    libxml2
-    libsecret
-    curl
-    libzip
-    librsvg
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-  ]
-  ++ lib.optional useUnrar unrar;
-
-  env.NIX_LDFLAGS = "-lpthread";
-
-  postPatch = "patchShebangs version.sh";
-
-  postInstall = ''
-    wrapProgram $out/bin/ahoviewer \
-    --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-    --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
-  '';
-
-  meta = {
-    homepage = "https://github.com/ahodesuka/ahoviewer";
-    description = "GTK2 image viewer, manga reader, and booru browser";
-    mainProgram = "ahoviewer";
-    maintainers = with lib.maintainers; [ xzfc ];
-    license = lib.licenses.mit;
-    # Unintentionally not working on Darwin:
-    # https://github.com/ahodesuka/ahoviewer/issues/62
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a086ec1d5fc9..65bfeedf2c7b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -281,6 +281,7 @@ mapAliases {
   afterstep = throw "'afterstep' has been removed as it was unmaintained upstream and depends on the deprecated GTK2 engine."; # Added 2026-07-23
   afuse = throw "'afuse' has been removed as it is unmaintained upstream, and depends on fuse2, which is deprecated"; # Added 2026-05-05
   agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
+  ahoviewer = throw "'ahoviewer' has been removed as it was unmaintained upstream and the packaged version depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
   akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
