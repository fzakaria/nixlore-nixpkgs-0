From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipe-viewer: move to pkgs/by-name
Date: Sat, 22 Aug 2026 22:45:47 +0000
Message-ID: <555529.patch.95be31e66f6c@nixpkgs.nixlore.dev>
In-Reply-To: <555529@nixpkgs.nixlore.dev>
References: <555529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555529/commits/95be31e66f6c84832cbb59dd49b48801813a76d2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/pipe-viewer/default.nix             | 119 ------------------
 pkgs/by-name/pi/pipe-viewer/package.nix       | 117 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 118 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/video/pipe-viewer/default.nix
 create mode 100644 pkgs/by-name/pi/pipe-viewer/package.nix

diff --git a/pkgs/applications/video/pipe-viewer/default.nix b/pkgs/applications/video/pipe-viewer/default.nix
deleted file mode 100644
index d39b87532508..000000000000
--- a/pkgs/applications/video/pipe-viewer/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  perl,
-  buildPerlModule,
-  makeWrapper,
-  wrapGAppsHook3,
-  withGtk3 ? false,
-  ffmpeg,
-  mpv,
-  wget,
-  xdg-utils,
-  yt-dlp,
-  TestPod,
-  Gtk3,
-}:
-let
-  perlEnv = perl.withPackages (
-    ps:
-    with ps;
-    [
-      AnyURIEscape
-      DataDump
-      Encode
-      FilePath
-      GetoptLong
-      HTTPMessage
-      IOCompress
-      IOCompressBrotli
-      JSON
-      JSONXS
-      LWPProtocolHttps
-      LWPUserAgentCached
-      Memoize
-      PathTools
-      ScalarListUtils
-      TermReadLineGnu
-      TextParsewords
-      UnicodeLineBreak
-    ]
-    ++ lib.optionals withGtk3 [
-      FileShareDir
-    ]
-  );
-in
-buildPerlModule rec {
-  pname = "pipe-viewer";
-  version = "0.5.8";
-
-  src = fetchFromGitHub {
-    owner = "trizen";
-    repo = "pipe-viewer";
-    tag = version;
-    hash = "sha256-24y/4NfGAyGkn9kUnuEoibkzUPBkgabE/Jp7NUNIHco=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals withGtk3 [ wrapGAppsHook3 ];
-
-  buildInputs = [
-    perlEnv
-  ]
-  # Can't be in perlEnv for wrapGAppsHook3 to work correctly
-  ++ lib.optional withGtk3 Gtk3;
-
-  # Not supported by buildPerlModule
-  # and the Perl code fails anyway
-  # when Getopt::Long sets $gtk in Build.PL:
-  # Modification of a read-only value attempted at /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-perl5.34.0-Getopt-Long-2.52/lib/perl5/site_perl/5.34.0/Getopt/Long.pm line 585.
-  #buildFlags = lib.optional withGtk3 "--gtk3";
-  postPatch = lib.optionalString withGtk3 ''
-    substituteInPlace Build.PL --replace 'my $gtk ' 'my $gtk = 1;#'
-  '';
-
-  nativeCheckInputs = [
-    TestPod
-  ];
-
-  dontWrapGApps = true;
-
-  postInstall = ''
-    cp -r share/* $out/share
-  '';
-
-  postFixup = ''
-    wrapProgram "$out/bin/pipe-viewer" \
-      --prefix PERL5LIB : "$PERL5LIB" \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          ffmpeg
-          mpv
-          wget
-          yt-dlp
-        ]
-      }"
-  ''
-  + lib.optionalString withGtk3 ''
-    # make xdg-open overrideable at runtime
-    wrapProgram "$out/bin/gtk-pipe-viewer" ''${gappsWrapperArgs[@]} \
-      --prefix PERL5LIB : "$PERL5LIB" \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          ffmpeg
-          mpv
-          wget
-          yt-dlp
-        ]
-      }" \
-      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
-  '';
-
-  meta = {
-    homepage = "https://github.com/trizen/pipe-viewer";
-    description = "CLI+GUI YouTube Client";
-    license = lib.licenses.artistic2;
-    maintainers = with lib.maintainers; [ julm ];
-    platforms = lib.platforms.all;
-    mainProgram = "pipe-viewer";
-  };
-}
diff --git a/pkgs/by-name/pi/pipe-viewer/package.nix b/pkgs/by-name/pi/pipe-viewer/package.nix
new file mode 100644
index 000000000000..06390e235191
--- /dev/null
+++ b/pkgs/by-name/pi/pipe-viewer/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  fetchFromGitHub,
+  perl,
+  makeWrapper,
+  wrapGAppsHook3,
+  withGtk3 ? false,
+  ffmpeg,
+  mpv,
+  wget,
+  xdg-utils,
+  yt-dlp,
+  perlPackages,
+}:
+let
+  perlEnv = perl.withPackages (
+    ps:
+    with ps;
+    [
+      AnyURIEscape
+      DataDump
+      Encode
+      FilePath
+      GetoptLong
+      HTTPMessage
+      IOCompress
+      IOCompressBrotli
+      JSON
+      JSONXS
+      LWPProtocolHttps
+      LWPUserAgentCached
+      Memoize
+      PathTools
+      ScalarListUtils
+      TermReadLineGnu
+      TextParsewords
+      UnicodeLineBreak
+    ]
+    ++ lib.optionals withGtk3 [
+      FileShareDir
+    ]
+  );
+in
+perlPackages.buildPerlModule rec {
+  pname = "pipe-viewer";
+  version = "0.5.8";
+
+  src = fetchFromGitHub {
+    owner = "trizen";
+    repo = "pipe-viewer";
+    tag = version;
+    hash = "sha256-24y/4NfGAyGkn9kUnuEoibkzUPBkgabE/Jp7NUNIHco=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals withGtk3 [ wrapGAppsHook3 ];
+
+  buildInputs = [
+    perlEnv
+  ]
+  # Can't be in perlEnv for wrapGAppsHook3 to work correctly
+  ++ lib.optional withGtk3 perlPackages.Gtk3;
+
+  # Not supported by buildPerlModule
+  # and the Perl code fails anyway
+  # when Getopt::Long sets $gtk in Build.PL:
+  # Modification of a read-only value attempted at /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-perl5.34.0-Getopt-Long-2.52/lib/perl5/site_perl/5.34.0/Getopt/Long.pm line 585.
+  #buildFlags = lib.optional withGtk3 "--gtk3";
+  postPatch = lib.optionalString withGtk3 ''
+    substituteInPlace Build.PL --replace 'my $gtk ' 'my $gtk = 1;#'
+  '';
+
+  nativeCheckInputs = [
+    perlPackages.TestPod
+  ];
+
+  dontWrapGApps = true;
+
+  postInstall = ''
+    cp -r share/* $out/share
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/pipe-viewer" \
+      --prefix PERL5LIB : "$PERL5LIB" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          ffmpeg
+          mpv
+          wget
+          yt-dlp
+        ]
+      }"
+  ''
+  + lib.optionalString withGtk3 ''
+    # make xdg-open overrideable at runtime
+    wrapProgram "$out/bin/gtk-pipe-viewer" ''${gappsWrapperArgs[@]} \
+      --prefix PERL5LIB : "$PERL5LIB" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          ffmpeg
+          mpv
+          wget
+          yt-dlp
+        ]
+      }" \
+      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
+  '';
+
+  meta = {
+    homepage = "https://github.com/trizen/pipe-viewer";
+    description = "CLI+GUI YouTube Client";
+    license = lib.licenses.artistic2;
+    maintainers = with lib.maintainers; [ julm ];
+    platforms = lib.platforms.all;
+    mainProgram = "pipe-viewer";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96c12dfee589..3a21252b4557 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8669,7 +8669,7 @@ with pkgs;
 
   gimpPlugins = recurseIntoAttrs (callPackage ../applications/graphics/gimp/plugins { });
 
-  gtk-pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { withGtk3 = true; };
+  gtk-pipe-viewer = pipe-viewer.override { withGtk3 = true; };
 
   jetbrains = (
     recurseIntoAttrs (
@@ -8981,8 +8981,6 @@ with pkgs;
 
   pinegrow6 = pinegrow.override { pinegrowVersion = "6"; };
 
-  pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { };
-
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
 
   pnglatex = with python3Packages; toPythonApplication pnglatex;
