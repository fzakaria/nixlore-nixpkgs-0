From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] scummvm: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:10 +0000
Message-ID: <455402.patch.018e0aec1a7f@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/018e0aec1a7fb8df2811c2aacd1f69057ac3cd13
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scummvm/games.nix   | 210 ++++++++++++++++++++++++++++
 pkgs/by-name/sc/scummvm/package.nix |  93 ++++++++++++
 pkgs/games/scummvm/default.nix      |  93 ------------
 pkgs/games/scummvm/games.nix        | 210 ----------------------------
 pkgs/top-level/all-packages.nix     |   4 +-
 5 files changed, 304 insertions(+), 306 deletions(-)
 create mode 100644 pkgs/by-name/sc/scummvm/games.nix
 create mode 100644 pkgs/by-name/sc/scummvm/package.nix
 delete mode 100644 pkgs/games/scummvm/default.nix
 delete mode 100644 pkgs/games/scummvm/games.nix

diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
new file mode 100644
index 000000000000..0275b50039da
--- /dev/null
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -0,0 +1,210 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeDesktopItem,
+  unzip,
+  writeText,
+  scummvm,
+  runtimeShell,
+}:
+
+let
+  desktopItem =
+    name: short: long: description:
+    makeDesktopItem {
+      categories = [
+        "Game"
+        "AdventureGame"
+      ];
+      comment = description;
+      desktopName = long;
+      exec = "@out@/bin/${short}";
+      genericName = description;
+      icon = "scummvm";
+      name = name;
+    };
+
+  run =
+    name: short: code:
+    writeText "${short}.sh" ''
+      #!${runtimeShell} -eu
+
+      exec ${scummvm}/bin/scummvm \
+        --path=@out@/share/${name} \
+        --fullscreen \
+        ${code}
+    '';
+
+  generic =
+    {
+      plong,
+      pshort,
+      pcode,
+      description,
+      version,
+      files,
+      docs ? [ "readme.txt" ],
+      ...
+    }@attrs:
+    let
+      attrs' = removeAttrs attrs [
+        "plong"
+        "pshort"
+        "pcode"
+        "description"
+        "docs"
+        "files"
+        "version"
+      ];
+      pname = lib.replaceStrings [ " " ":" ] [ "-" "" ] (lib.toLower plong);
+    in
+    stdenv.mkDerivation (
+      {
+        name = "${pname}-${version}";
+
+        nativeBuildInputs = [ unzip ];
+
+        dontBuild = true;
+        dontFixup = true;
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir -p $out/bin $out/share/{applications,${pname},doc/${pname}}
+
+          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/doc/${pname}") docs)}
+          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/${pname}") files)}
+
+          substitute ${run pname pshort pcode} $out/bin/${pshort} \
+            --subst-var out
+          substitute ${
+            desktopItem pname pshort plong description
+          }/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop \
+            --subst-var out
+
+          chmod 0755 $out/bin/${pshort}
+
+          runHook postInstall
+        '';
+
+        meta = with lib; {
+          homepage = "https://www.scummvm.org";
+          license = licenses.free; # refer to the readme for exact wording
+          maintainers = with maintainers; [ peterhoeg ];
+          inherit description;
+          inherit (scummvm.meta) platforms;
+        };
+      }
+      // attrs'
+    );
+
+in
+{
+  beneath-a-steel-sky = generic rec {
+    plong = "Beneath a Steel Sky";
+    pshort = "bass";
+    pcode = "sky";
+    description = "2D point-and-click science fiction thriller set in a bleak vision of the future";
+    version = "1.2";
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/${pshort}-cd-${version}.zip";
+      sha256 = "14s5jz67kavm8l15gfm5xb7pbpn8azrv460mlxzzvdpa02a9n82k";
+    };
+    files = [ "sky.*" ];
+  };
+
+  broken-sword-25 = generic rec {
+    plong = "Broken Sword 2.5";
+    pshort = "sword25";
+    pcode = "sword25";
+    description = "Fan game of the Broken Sword series";
+    version = "1.0";
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/${pshort}-v${version}.zip";
+      sha256 = "0ivj1vflfpih5bs5a902mab88s4d77fwm3ya3fk7pammzc8gjqzz";
+    };
+    sourceRoot = ".";
+    docs = [
+      "README"
+      "license-original.txt"
+    ];
+    files = [ "data.b25c" ];
+  };
+
+  drascula-the-vampire-strikes-back = generic rec {
+    plong = "Drascula: The Vampire Strikes Back";
+    pshort = "drascula";
+    pcode = "drascula";
+    description = "Spanish 2D classic point & click style adventure with tons of humor and an easy interface";
+    version = "1.0";
+    # srcs = {
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/${pshort}-${version}.zip";
+      sha256 = "1pj29rpb754sn6a56f8brfv6f2m1p5qgaqik7d68pfi2bb5zccdp";
+    };
+    # audio = fetchurl {
+    # url = "mirror://sourceforge/scummvm/${pshort}-audio-flac-2.0.zip";
+    # sha256 = "1zmqhrby8f5sj1qy6xjdgkvk9wyhr3nw8ljrrl58fmxb83x1rryw";
+    # };
+    # };
+    sourceRoot = ".";
+    docs = [
+      "readme.txt"
+      "drascula.doc"
+    ];
+    files = [ "Packet.001" ];
+  };
+
+  dreamweb = generic rec {
+    plong = "Dreamweb";
+    pshort = "dreamweb";
+    pcode = "dreamweb";
+    description = "2D point-and-click cyberpunk top-down adventure game";
+    version = "1.1";
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/${pshort}-cd-uk-${version}.zip";
+      sha256 = "0hh1p3rd7s0ckvri14lc6wdry9vv0vn4h4744v2n4zg63j8i6vsa";
+    };
+    sourceRoot = ".";
+    docs = [ "license.txt" ];
+    files = [
+      "DREAMWEB.*"
+      "SPEECH"
+      "track01.flac"
+    ];
+  };
+
+  flight-of-the-amazon-queen = generic rec {
+    plong = "Flight of the Amazon Queen";
+    pshort = "fotaq";
+    pcode = "queen";
+    description = "2D point-and-click adventure game set in the 1940s";
+    version = "1.1";
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/FOTAQ_Talkie-${version}.zip";
+      sha256 = "1a6q71q1dl9vvw2qqsxk5h1sv0gaqy6236zr5905w2is01gdsp52";
+    };
+    sourceRoot = ".";
+    files = [ "*.1c" ];
+  };
+
+  lure-of-the-temptress = generic rec {
+    plong = "Lure of the Temptress";
+    pshort = "lott";
+    pcode = "lure";
+    description = "2D point-and-click adventure game with a fantasy theme";
+    version = "1.1";
+    src = fetchurl {
+      url = "mirror://sourceforge/scummvm/lure-${version}.zip";
+      sha256 = "0201i70qcs1m797kvxjx3ygkhg6kcl5yf49sihba2ga8l52q45zk";
+    };
+    docs = [
+      "README"
+      "*.txt"
+      "*.pdf"
+      "*.PDF"
+    ];
+    files = [ "*.vga" ];
+  };
+}
diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
new file mode 100644
index 000000000000..15831abecef0
--- /dev/null
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nasm,
+  alsa-lib,
+  curl,
+  flac,
+  fluidsynth,
+  freetype,
+  libjpeg,
+  libmad,
+  libmpeg2,
+  libogg,
+  libtheora,
+  libvorbis,
+  libGLU,
+  libGL,
+  libX11,
+  SDL2,
+  zlib,
+  cctools,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scummvm";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "scummvm";
+    repo = "scummvm";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+MM47piuXuIBmAQd0g/cAg5t02qSQ0sw/DwFrMUSIAA=";
+  };
+
+  nativeBuildInputs = [ nasm ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libGLU
+      libGL
+    ]
+    ++ [
+      curl
+      freetype
+      flac
+      fluidsynth
+      libjpeg
+      libmad
+      libmpeg2
+      libogg
+      libtheora
+      libvorbis
+      SDL2
+      libX11
+      zlib
+    ];
+
+  dontDisableStatic = true;
+
+  enableParallelBuilding = true;
+
+  configurePlatforms = [ "host" ];
+  configureFlags = [
+    "--enable-release"
+  ];
+
+  # They use 'install -s', that calls the native strip instead of the cross
+  postConfigure = ''
+    sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace config.mk \
+      --replace-fail ${stdenv.hostPlatform.config}-ranlib ${cctools}/bin/ranlib
+  '';
+
+  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Program to run certain classic graphical point-and-click adventure games (such as Monkey Island)";
+    mainProgram = "scummvm";
+    homepage = "https://www.scummvm.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
deleted file mode 100644
index 54e4c74bd414..000000000000
--- a/pkgs/games/scummvm/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nasm,
-  alsa-lib,
-  curl,
-  flac,
-  fluidsynth,
-  freetype,
-  libjpeg,
-  libmad,
-  libmpeg2,
-  libogg,
-  libtheora,
-  libvorbis,
-  libGLU,
-  libGL,
-  libX11,
-  SDL2,
-  zlib,
-  cctools,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "scummvm";
-  version = "2.9.1";
-
-  src = fetchFromGitHub {
-    owner = "scummvm";
-    repo = "scummvm";
-    rev = "v${version}";
-    hash = "sha256-+MM47piuXuIBmAQd0g/cAg5t02qSQ0sw/DwFrMUSIAA=";
-  };
-
-  nativeBuildInputs = [ nasm ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      libGLU
-      libGL
-    ]
-    ++ [
-      curl
-      freetype
-      flac
-      fluidsynth
-      libjpeg
-      libmad
-      libmpeg2
-      libogg
-      libtheora
-      libvorbis
-      SDL2
-      libX11
-      zlib
-    ];
-
-  dontDisableStatic = true;
-
-  enableParallelBuilding = true;
-
-  configurePlatforms = [ "host" ];
-  configureFlags = [
-    "--enable-release"
-  ];
-
-  # They use 'install -s', that calls the native strip instead of the cross
-  postConfigure = ''
-    sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace config.mk \
-      --replace-fail ${stdenv.hostPlatform.config}-ranlib ${cctools}/bin/ranlib
-  '';
-
-  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Program to run certain classic graphical point-and-click adventure games (such as Monkey Island)";
-    mainProgram = "scummvm";
-    homepage = "https://www.scummvm.org/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.peterhoeg ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/games/scummvm/games.nix b/pkgs/games/scummvm/games.nix
deleted file mode 100644
index 0275b50039da..000000000000
--- a/pkgs/games/scummvm/games.nix
+++ /dev/null
@@ -1,210 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeDesktopItem,
-  unzip,
-  writeText,
-  scummvm,
-  runtimeShell,
-}:
-
-let
-  desktopItem =
-    name: short: long: description:
-    makeDesktopItem {
-      categories = [
-        "Game"
-        "AdventureGame"
-      ];
-      comment = description;
-      desktopName = long;
-      exec = "@out@/bin/${short}";
-      genericName = description;
-      icon = "scummvm";
-      name = name;
-    };
-
-  run =
-    name: short: code:
-    writeText "${short}.sh" ''
-      #!${runtimeShell} -eu
-
-      exec ${scummvm}/bin/scummvm \
-        --path=@out@/share/${name} \
-        --fullscreen \
-        ${code}
-    '';
-
-  generic =
-    {
-      plong,
-      pshort,
-      pcode,
-      description,
-      version,
-      files,
-      docs ? [ "readme.txt" ],
-      ...
-    }@attrs:
-    let
-      attrs' = removeAttrs attrs [
-        "plong"
-        "pshort"
-        "pcode"
-        "description"
-        "docs"
-        "files"
-        "version"
-      ];
-      pname = lib.replaceStrings [ " " ":" ] [ "-" "" ] (lib.toLower plong);
-    in
-    stdenv.mkDerivation (
-      {
-        name = "${pname}-${version}";
-
-        nativeBuildInputs = [ unzip ];
-
-        dontBuild = true;
-        dontFixup = true;
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir -p $out/bin $out/share/{applications,${pname},doc/${pname}}
-
-          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/doc/${pname}") docs)}
-          ${lib.concatStringsSep "\n" (map (f: "mv ${f} $out/share/${pname}") files)}
-
-          substitute ${run pname pshort pcode} $out/bin/${pshort} \
-            --subst-var out
-          substitute ${
-            desktopItem pname pshort plong description
-          }/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop \
-            --subst-var out
-
-          chmod 0755 $out/bin/${pshort}
-
-          runHook postInstall
-        '';
-
-        meta = with lib; {
-          homepage = "https://www.scummvm.org";
-          license = licenses.free; # refer to the readme for exact wording
-          maintainers = with maintainers; [ peterhoeg ];
-          inherit description;
-          inherit (scummvm.meta) platforms;
-        };
-      }
-      // attrs'
-    );
-
-in
-{
-  beneath-a-steel-sky = generic rec {
-    plong = "Beneath a Steel Sky";
-    pshort = "bass";
-    pcode = "sky";
-    description = "2D point-and-click science fiction thriller set in a bleak vision of the future";
-    version = "1.2";
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-cd-${version}.zip";
-      sha256 = "14s5jz67kavm8l15gfm5xb7pbpn8azrv460mlxzzvdpa02a9n82k";
-    };
-    files = [ "sky.*" ];
-  };
-
-  broken-sword-25 = generic rec {
-    plong = "Broken Sword 2.5";
-    pshort = "sword25";
-    pcode = "sword25";
-    description = "Fan game of the Broken Sword series";
-    version = "1.0";
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-v${version}.zip";
-      sha256 = "0ivj1vflfpih5bs5a902mab88s4d77fwm3ya3fk7pammzc8gjqzz";
-    };
-    sourceRoot = ".";
-    docs = [
-      "README"
-      "license-original.txt"
-    ];
-    files = [ "data.b25c" ];
-  };
-
-  drascula-the-vampire-strikes-back = generic rec {
-    plong = "Drascula: The Vampire Strikes Back";
-    pshort = "drascula";
-    pcode = "drascula";
-    description = "Spanish 2D classic point & click style adventure with tons of humor and an easy interface";
-    version = "1.0";
-    # srcs = {
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-${version}.zip";
-      sha256 = "1pj29rpb754sn6a56f8brfv6f2m1p5qgaqik7d68pfi2bb5zccdp";
-    };
-    # audio = fetchurl {
-    # url = "mirror://sourceforge/scummvm/${pshort}-audio-flac-2.0.zip";
-    # sha256 = "1zmqhrby8f5sj1qy6xjdgkvk9wyhr3nw8ljrrl58fmxb83x1rryw";
-    # };
-    # };
-    sourceRoot = ".";
-    docs = [
-      "readme.txt"
-      "drascula.doc"
-    ];
-    files = [ "Packet.001" ];
-  };
-
-  dreamweb = generic rec {
-    plong = "Dreamweb";
-    pshort = "dreamweb";
-    pcode = "dreamweb";
-    description = "2D point-and-click cyberpunk top-down adventure game";
-    version = "1.1";
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/${pshort}-cd-uk-${version}.zip";
-      sha256 = "0hh1p3rd7s0ckvri14lc6wdry9vv0vn4h4744v2n4zg63j8i6vsa";
-    };
-    sourceRoot = ".";
-    docs = [ "license.txt" ];
-    files = [
-      "DREAMWEB.*"
-      "SPEECH"
-      "track01.flac"
-    ];
-  };
-
-  flight-of-the-amazon-queen = generic rec {
-    plong = "Flight of the Amazon Queen";
-    pshort = "fotaq";
-    pcode = "queen";
-    description = "2D point-and-click adventure game set in the 1940s";
-    version = "1.1";
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/FOTAQ_Talkie-${version}.zip";
-      sha256 = "1a6q71q1dl9vvw2qqsxk5h1sv0gaqy6236zr5905w2is01gdsp52";
-    };
-    sourceRoot = ".";
-    files = [ "*.1c" ];
-  };
-
-  lure-of-the-temptress = generic rec {
-    plong = "Lure of the Temptress";
-    pshort = "lott";
-    pcode = "lure";
-    description = "2D point-and-click adventure game with a fantasy theme";
-    version = "1.1";
-    src = fetchurl {
-      url = "mirror://sourceforge/scummvm/lure-${version}.zip";
-      sha256 = "0201i70qcs1m797kvxjx3ygkhg6kcl5yf49sihba2ga8l52q45zk";
-    };
-    docs = [
-      "README"
-      "*.txt"
-      "*.pdf"
-      "*.PDF"
-    ];
-    files = [ "*.vga" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac4c21b29bea..044183deddec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13343,9 +13343,7 @@ with pkgs;
     buildShareware = true;
   };
 
-  scummvm = callPackage ../games/scummvm { };
-
-  inherit (callPackage ../games/scummvm/games.nix { })
+  inherit (callPackage ../by-name/sc/scummvm/games.nix { })
     beneath-a-steel-sky
     broken-sword-25
     drascula-the-vampire-strikes-back
