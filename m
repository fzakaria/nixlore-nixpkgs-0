From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimpc: drop
Date: Sat, 06 Jun 2026 14:20:00 +0000
Message-ID: <528812.patch.a4d504106291@nixpkgs.nixlore.dev>
In-Reply-To: <528812@nixpkgs.nixlore.dev>
References: <528812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528812/commits/a4d504106291e5e5769f637f32a6ad467418f8fc
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimpc/package.nix | 61 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vimpc/package.nix

diff --git a/pkgs/by-name/vi/vimpc/package.nix b/pkgs/by-name/vi/vimpc/package.nix
deleted file mode 100644
index ac72e3955499..000000000000
--- a/pkgs/by-name/vi/vimpc/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
-  libmpdclient,
-  ncurses,
-  pcre,
-  pkg-config,
-  taglib,
-  curl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.09.2";
-  pname = "vimpc";
-
-  src = fetchFromGitHub {
-    owner = "boysetsfrog";
-    repo = "vimpc";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0lswzkap2nm7v5h7ppb6a64cb35rajysd09nb204rxgrkij4m6nx";
-  };
-
-  patches = [
-    # Pull fix pending upstream inclusion for ncurses-6.3:
-    #  https://github.com/boysetsfrog/vimpc/pull/100
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/boysetsfrog/vimpc/commit/055ecdce0720fdfc9ec2528c520b6c33da36271b.patch";
-      sha256 = "01p858jjxm0bf8hnk1z8h45j8c1y9i995mafa6ff3vg9vlak61pv";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs = [
-    libmpdclient
-    ncurses
-    pcre
-    taglib
-    curl
-  ];
-
-  postInstall = ''
-    mkdir -p $out/etc
-    cp doc/vimpcrc.example $out/etc
-  '';
-
-  meta = {
-    description = "Vi/vim inspired client for the Music Player Daemon (mpd)";
-    homepage = "https://github.com/boysetsfrog/vimpc";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ pSub ];
-    mainProgram = "vimpc";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 860584e73a64..530b8ef348fd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2242,6 +2242,7 @@ mapAliases {
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-27
   vim_configurable = throw "'vim_configurable' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
   vimHugeX = throw "'vimHugeX' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
+  vimpc = throw "'vimpc' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   virtkey = throw "'virtkey' has been removed, as it was unmaintained, abandoned upstream, and relied on gtk2."; # Added 2025-10-12
   vistafonts = throw "'vistafonts' has been renamed to/replaced by 'vista-fonts'"; # Converted to throw 2025-10-27
