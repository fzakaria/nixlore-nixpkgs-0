From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pokemmo-installer: drop
Date: Wed, 19 Aug 2026 19:08:23 +0000
Message-ID: <554418.patch.260e02edca27@nixpkgs.nixlore.dev>
In-Reply-To: <554418@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418/commits/260e02edca27b8422b1079284326fbae2bfc4f4b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo-installer/package.nix | 73 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/po/pokemmo-installer/package.nix

diff --git a/pkgs/by-name/po/pokemmo-installer/package.nix b/pkgs/by-name/po/pokemmo-installer/package.nix
deleted file mode 100644
index 3a57de350668..000000000000
--- a/pkgs/by-name/po/pokemmo-installer/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  makeWrapper,
-  coreutils,
-  findutils,
-  gnugrep,
-  jre,
-  openssl,
-  util-linux,
-  wget,
-  which,
-  zenity,
-  libGL,
-  libpulseaudio,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pokemmo-installer";
-  version = "1.4.8";
-
-  src = fetchFromGitLab {
-    owner = "coringao";
-    repo = "pokemmo-installer";
-    tag = finalAttrs.version;
-    hash = "sha256-uSbnXBpkeGM9X6DU7AikT7hG/emu67PXuGdm6xfB8To=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installFlags = [
-    "PREFIX=${placeholder "out"}"
-
-    # BINDIR defaults to $(PREFIX)/games
-    "BINDIR=${placeholder "out"}/bin"
-  ];
-
-  postFixup = ''
-    wrapProgram "$out/bin/pokemmo-installer" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          findutils
-          gnugrep
-          jre
-          openssl
-          util-linux
-          wget
-          which
-          zenity
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libGL
-          libpulseaudio
-        ]
-      }
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Installer and Launcher for the PokeMMO emulator";
-    homepage = "https://pokemmo.eu";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = lib.platforms.linux;
-    mainProgram = "pokemmo-installer";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a140fabc2217..798da9c008fa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2142,6 +2142,7 @@ mapAliases {
   podofo_0_9 = throw "'podofo_0_9' has been deprecated, it may be replaced by 'podofo0'"; # Added 2026-05-08
   podofo_0_10 = warnAlias "'podofo_0_10' has been renamed to 'podofo0'" podofo0; # Added 2026-05-08
   podofo_1_0 = throw "'podofo_1_0' has been deprecated in favour of 'podofo'"; # Added 2026-05-08
+  pokemmo-installer = throw "'pokemmo-installer' has been removed due to an inactive upstream, and `pokemmo` is now directly packaged"; # Added 2026-10-01
   polar-bookshelf1 = throw "'polar-bookshelf1' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-01
   polar-bookshelf = throw "'polar-bookshelf' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-01
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
