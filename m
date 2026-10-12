From: "hydrastro" <9256943+hydrastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding wrxvt: a terminal emulator, based on urxvt-unicode
Date: Mon, 12 Oct 2026 21:37:03 +0000
Message-ID: <573389.patch.2294d763b88a@nixpkgs.nixlore.dev>
In-Reply-To: <573389@nixpkgs.nixlore.dev>
References: <573389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573389/commits/2294d763b88a3b924ff2b2590046bb901c5bf830
X-GitHub-Login: hydrastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |   5 +
 nixos/tests/terminal-emulators.nix |   2 +
 pkgs/by-name/wr/wrxvt/package.nix  | 150 +++++++++++++++++++++++++++++
 3 files changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/wr/wrxvt/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e942daf5275..28dfc67cbf03 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11933,6 +11933,11 @@
     github = "hxtmdev";
     githubId = 7771007;
   };
+  hydrastro = {
+    name = "hydrastro";
+    github = "hydrastro";
+    githubId = 9256943;
+  };
   hythera = {
     name = "Hythera";
     github = "Hythera";
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index e0913974b86d..84aaa5338eb6 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -107,6 +107,8 @@ let
     # times out after spending many hours
     #wezterm.pkg = p: p.wezterm;
 
+    wrxvt.pkg = p: p.wrxvt;
+
     xfce4-terminal.pkg = p: p.xfce4-terminal;
 
     xterm.pkg = p: p.xterm;
diff --git a/pkgs/by-name/wr/wrxvt/package.nix b/pkgs/by-name/wr/wrxvt/package.nix
new file mode 100644
index 000000000000..d4925f1c4d8a
--- /dev/null
+++ b/pkgs/by-name/wr/wrxvt/package.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  copyDesktopItems,
+  makeDesktopItem,
+  libev,
+  libx11,
+  libxt,
+  libxft,
+  libxrender,
+  libxext,
+  ncurses,
+  fontconfig,
+  freetype,
+  harfbuzz,
+  gdk-pixbuf,
+  openssl,
+  perl,
+  libptytty,
+  nixosTests,
+  perlSupport ? true,
+  gdkPixbufSupport ? true,
+  emojiSequences ? true,
+  shareTls ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wrxvt";
+  version = "9.32";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hydrastro";
+    repo = "wrxvt";
+    rev = "bf07902da01c13b5fccd88a61c12ffb831959981";
+    hash = "sha256-ILZgxImjzY6EiXTXO4eolCHr7nVC5XCPySUPfOXEXTA=";
+  };
+
+  # rxvt-unicode compiles libev in from libev/, a separate CVS module that
+  # isn't in the repository; nixpkgs' libev source is the same release
+  postUnpack = ''
+    tar -xzf ${libev.src}
+    mv libev-${libev.version} "$sourceRoot/libev"
+  '';
+
+  outputs = [
+    "out"
+    "terminfo"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libx11
+    libxt
+    libxft
+    libxrender
+    ncurses # tic, for the terminfo output
+    fontconfig
+    freetype
+    libptytty
+  ]
+  ++ lib.optionals perlSupport [
+    perl
+    libxext
+  ]
+  ++ lib.optional gdkPixbufSupport gdk-pixbuf
+  ++ lib.optional emojiSequences harfbuzz
+  ++ lib.optional shareTls openssl;
+
+  configureFlags = [
+    "--with-terminfo=${placeholder "terminfo"}/share/terminfo"
+    "--enable-everything"
+    "--enable-256-color"
+    (lib.enableFeature perlSupport "perl")
+    (lib.enableFeature gdkPixbufSupport "pixbuf")
+    (lib.enableFeature emojiSequences "emoji-sequences")
+    (lib.enableFeature shareTls "share-tls")
+    "CXXFLAGS=-std=c++17"
+  ];
+
+  env = {
+    LDFLAGS = toString [
+      "-lfontconfig"
+      "-lXrender"
+      "-lpthread"
+    ];
+    CFLAGS = "-I${freetype.dev}/include/freetype2";
+  };
+
+  preConfigure = ''
+    # tic writes the terminfo entry here (see man tic)
+    mkdir -p $terminfo/share/terminfo
+    export TERMINFO=$terminfo/share/terminfo
+  ''
+  + lib.optionalString perlSupport ''
+    # the perl library ends up on PERL5LIB through lib/perl5/site_perl
+    mkdir -p $out/$(dirname ${perl.libPrefix})
+    ln -s $out/lib/urxvt $out/${perl.libPrefix}
+  '';
+
+  enableParallelBuilding = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "wrxvt";
+      exec = "wrxvt";
+      icon = "utilities-terminal";
+      comment = finalAttrs.meta.description;
+      desktopName = "wrxvt";
+      genericName = "Terminal";
+      categories = [
+        "System"
+        "TerminalEmulator"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/nix-support
+    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+  '';
+
+  passthru.tests.test = nixosTests.terminal-emulators.wrxvt;
+
+  meta = {
+    description = "rxvt-unicode improved";
+    longDescription = ''
+      wrxvt is rxvt-unicode with what newer terminals do: sixel and kitty
+      pictures (Unicode placeholders too), the kitty keyboard protocol,
+      OSC 8 hyperlinks, OSC 52, synchronized output, grapheme clusters
+      (mode 2027), shell integration (OSC 7 and 133), 24-bit colour,
+      underline styles, sharing the terminal on a web page, asciinema
+      recordings and keyboard hints, keeping rxvt-unicode's speed, its
+      perl extensions and its daemon.
+    '';
+    homepage = "https://github.com/hydrastro/wrxvt";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ hydrastro ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wrxvt";
+  };
+})
