From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmanx-gtk2: drop
Date: Thu, 19 Mar 2026 22:05:07 +0000
Message-ID: <501443.patch.145ac8bc7cd8@nixpkgs.nixlore.dev>
In-Reply-To: <501443@nixpkgs.nixlore.dev>
References: <501443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501443/commits/145ac8bc7cd8176a5827119dbcaaa800d919da22
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmanx-gtk2/package.nix | 51 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/pc/pcmanx-gtk2/package.nix

diff --git a/pkgs/by-name/pc/pcmanx-gtk2/package.nix b/pkgs/by-name/pc/pcmanx-gtk2/package.nix
deleted file mode 100644
index 72ce2a596bdc..000000000000
--- a/pkgs/by-name/pc/pcmanx-gtk2/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk2,
-  libxft,
-  intltool,
-  automake,
-  autoconf,
-  libtool,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pcmanx-gtk2";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "pcman-bbs";
-    repo = "pcmanx";
-    rev = finalAttrs.version;
-    sha256 = "0fbwd149wny67rfhczz4cbh713a1qnswjiz7b6c2bxfcwh51f9rc";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-    intltool
-  ];
-  buildInputs = [
-    gtk2
-    libxft
-    libtool
-  ];
-
-  preConfigure = ''
-    ./autogen.sh
-    # libtoolize generates configure script which uses older version of automake, we need to autoreconf it
-    cd libltdl; autoreconf; cd ..
-  '';
-
-  meta = {
-    homepage = "https://pcman.ptt.cc";
-    license = lib.licenses.gpl2;
-    description = "Telnet BBS browser with GTK interface";
-    maintainers = [ lib.maintainers.sifmelcara ];
-    platforms = lib.platforms.linux;
-    mainProgram = "pcmanx";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fee3a804dcfb..6aeda5c34501 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1530,6 +1530,7 @@ mapAliases {
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
+  pcmanx-gtk2 = throw "'pcmanx-gtk2' has been removed has gtk2 has reach end of life"; # Added 2026-03-19
   pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
   pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
