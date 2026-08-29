From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midisheetmusic: drop
Date: Sat, 29 Aug 2026 21:18:29 +0000
Message-ID: <557827.patch.11e4d00631e1@nixpkgs.nixlore.dev>
In-Reply-To: <557827@nixpkgs.nixlore.dev>
References: <557827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557827/commits/11e4d00631e12fc6cf70f9f00b4b817015535fd1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/midisheetmusic/package.nix | 105 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 2 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/mi/midisheetmusic/package.nix

diff --git a/pkgs/by-name/mi/midisheetmusic/package.nix b/pkgs/by-name/mi/midisheetmusic/package.nix
deleted file mode 100644
index 5e89914676a0..000000000000
--- a/pkgs/by-name/mi/midisheetmusic/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  mono,
-  mkNugetDeps,
-  makeWrapper,
-  makeFontsConf,
-  gtk2,
-  cups,
-  timidity,
-}:
-
-let
-  deps = mkNugetDeps {
-    name = "midisheetmusic-deps";
-    nugetDeps =
-      { fetchNuGet }:
-      [
-        (fetchNuGet {
-          pname = "NUnit.Console";
-          version = "3.0.1";
-          hash = "sha256-FkzpEk12msmUp5I05ZzlGiG+UInoYhBmar/vB5Gt4H8=";
-        })
-        (fetchNuGet {
-          pname = "NUnit";
-          version = "2.6.4";
-          hash = "sha256-Kkft3QO9T5WwsvyPRNGT2nut7RS7OWArDjIYxvwA8qU=";
-        })
-      ];
-  };
-
-  version = "2.6";
-in
-stdenv.mkDerivation {
-  pname = "midisheetmusic";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/midisheetmusic/MidiSheetMusic-${version}-linux-src.tar.gz";
-    sha256 = "05c6zskj50g29f51lx8fvgzsi3f31z01zj6ssjjrgr7jfs7ak70p";
-  };
-
-  nativeBuildInputs = [
-    mono
-    makeWrapper
-  ];
-
-  buildPhase = ''
-    for i in Classes/MidiPlayer.cs Classes/MidiSheetMusic.cs
-    do
-      substituteInPlace $i --replace-fail "/usr/bin/timidity" "${timidity}/bin/timidity"
-    done
-
-    ./build.sh
-  '';
-
-  doCheck = true;
-
-  checkPhase = ''
-    # Resolves the warning "Fontconfig error: No writable cache directories"
-    export XDG_CACHE_HOME="$(mktemp -d)"
-
-    # Adds one file with tests that's missing from compiliation
-    # Makes sure NUnit framework from NuGet can be found
-    substituteInPlace UnitTestDLL.csproj \
-      --replace-fail '</Compile>' '</Compile><Compile Include="Classes\UnitTest.cs"/>' \
-      --replace-fail 'nunit.framework.dll' '${deps}/share/nuget/packages/nunit/2.6.4/lib/nunit.framework.dll'
-    ./build_unit_test.sh
-
-    # 2 tests are still failing, we exclude them for now
-    mono ${deps}/share/nuget/packages/nunit.console/3.0.1/tools/nunit3-console.exe bin/Debug/UnitTest.dll \
-      --where "test != 'MidiFileTest.TestChangeSoundTrack' && test != 'MidiFileTest.TestChangeSoundPerChannelTracks'"
-  '';
-
-  # This fixes tests that fail because of missing fonts
-  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
-
-  installPhase = ''
-    mkdir -p $out/share/applications $out/bin
-
-    cp deb/midisheetmusic.desktop $out/share/applications
-    install -D NotePair.png $out/share/icons/hicolor/256x256/apps/midisheetmusic.png
-    cp bin/Debug/MidiSheetMusic.exe $out/bin/.MidiSheetMusic.exe
-
-    makeWrapper ${mono}/bin/mono $out/bin/midisheetmusic.mono.exe \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          gtk2
-          cups
-        ]
-      } \
-      --prefix PATH : ${lib.makeBinPath [ timidity ]} \
-      --add-flags $out/bin/.MidiSheetMusic.exe
-  '';
-
-  meta = {
-    description = "Convert MIDI Files to Piano Sheet Music for two hands";
-    mainProgram = "midisheetmusic.mono.exe";
-    homepage = "http://midisheetmusic.com";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.mdarocha ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 30ba639b6469..ee4738578efa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1664,6 +1664,7 @@ mapAliases {
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
   microcodeIntel = throw "'microcodeIntel' has been renamed to/replaced by 'microcode-intel'"; # Converted to throw 2025-10-27
   microsoft_gsl = throw "'microsoft_gsl' has been renamed to/replaced by 'microsoft-gsl'"; # Converted to throw 2025-10-27
+  midisheetmusic = throw "'midisheetmusic' has been removed because it relies on gtk2"; # Added 2026-08-29
   MIDIVisualizer = throw "'MIDIVisualizer' has been renamed to/replaced by 'midivisualizer'"; # Converted to throw 2025-10-27
   midori = throw "'midori' original project has been abandoned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19
   midori-unwrapped = throw "'midori' original project has been abandoned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19
