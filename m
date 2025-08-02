From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/59] colloid-kde: drop
Date: Sat, 02 Aug 2025 07:02:23 +0000
Message-ID: <430298.patch.659ab6b83a61@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/659ab6b83a61bf8b713721cce7266865d7d56b82
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 pkgs/data/themes/colloid-kde/default.nix | 77 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/data/themes/colloid-kde/default.nix

diff --git a/pkgs/data/themes/colloid-kde/default.nix b/pkgs/data/themes/colloid-kde/default.nix
deleted file mode 100644
index ef620f4e3270..000000000000
--- a/pkgs/data/themes/colloid-kde/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  kdeclarative,
-  plasma-framework,
-  plasma-workspace,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "colloid-kde";
-  version = "unstable-2023-07-04";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = pname;
-    rev = "0b79befdad9b442b5a8287342c4b7e47ff87d555";
-    hash = "sha256-AYH9fW20/p+mq6lxR1lcCV1BQ/kgcsjHncpMvYWXnWA=";
-  };
-
-  outputs = [
-    "out"
-    "sddm"
-  ];
-
-  postPatch = ''
-    patchShebangs install.sh
-
-    substituteInPlace install.sh \
-      --replace '$HOME/.local' $out \
-      --replace '$HOME/.config' $out/share
-
-    substituteInPlace sddm/install.sh \
-      --replace /usr $sddm \
-      --replace '$(cd $(dirname $0) && pwd)' . \
-      --replace '"$UID" -eq "$ROOT_UID"' true
-
-    substituteInPlace sddm/Colloid/Main.qml \
-      --replace /usr $sddm
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/latte
-
-    name= HOME="$TMPDIR" \
-    ./install.sh --dest $out/share/themes
-
-    mkdir -p $sddm/share/sddm/themes
-    cd sddm
-    source install.sh
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    # Propagate sddm theme dependencies to user env otherwise sddm
-    # does not find them. Putting them in buildInputs is not enough.
-
-    mkdir -p $sddm/nix-support
-
-    printWords ${kdeclarative.bin} ${plasma-framework} ${plasma-workspace} \
-      >> $sddm/nix-support/propagated-user-env-packages
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Clean and concise theme for KDE Plasma desktop";
-    homepage = "https://github.com/vinceliuice/Colloid-kde-theme";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = [ maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aece44a19e8e..bb458d617b13 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -464,6 +464,7 @@ mapAliases {
   clwrapperFunction = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   CoinMP = coinmp; # Added 2024-06-12
   collada-dom = opencollada; # added 2024-02-21
+  colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
   colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
   connman-ncurses = throw "'connman-ncurses' has been removed due to lack of maintenance upstream."; # Added 2025-05-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb6fd1131fef..95ed0193511a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11155,8 +11155,6 @@ with pkgs;
 
   bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
 
-  colloid-kde = libsForQt5.callPackage ../data/themes/colloid-kde { };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
