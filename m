From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] image_optim: migrate to by-name
Date: Tue, 04 Nov 2025 14:39:20 +0000
Message-ID: <458489.patch.69348348512b@nixpkgs.nixlore.dev>
In-Reply-To: <458489@nixpkgs.nixlore.dev>
References: <458489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458489/commits/69348348512bd5d72c8c601ad275ba97c71ba786
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/image_optim/Gemfile |  2 -
 .../graphics/image_optim/Gemfile.lock         | 23 -----
 .../graphics/image_optim/default.nix          | 94 -------------------
 .../graphics/image_optim/gemset.nix           | 69 --------------
 pkgs/by-name/im/image_optim/Gemfile           |  2 +
 pkgs/by-name/im/image_optim/Gemfile.lock      | 23 +++++
 pkgs/by-name/im/image_optim/gemset.nix        | 69 ++++++++++++++
 pkgs/by-name/im/image_optim/package.nix       | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 188 insertions(+), 190 deletions(-)
 delete mode 100644 pkgs/applications/graphics/image_optim/Gemfile
 delete mode 100644 pkgs/applications/graphics/image_optim/Gemfile.lock
 delete mode 100644 pkgs/applications/graphics/image_optim/default.nix
 delete mode 100644 pkgs/applications/graphics/image_optim/gemset.nix
 create mode 100644 pkgs/by-name/im/image_optim/Gemfile
 create mode 100644 pkgs/by-name/im/image_optim/Gemfile.lock
 create mode 100644 pkgs/by-name/im/image_optim/gemset.nix
 create mode 100644 pkgs/by-name/im/image_optim/package.nix

diff --git a/pkgs/applications/graphics/image_optim/Gemfile b/pkgs/applications/graphics/image_optim/Gemfile
deleted file mode 100644
index d6a0f13a4c1a..000000000000
--- a/pkgs/applications/graphics/image_optim/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'image_optim'
diff --git a/pkgs/applications/graphics/image_optim/Gemfile.lock b/pkgs/applications/graphics/image_optim/Gemfile.lock
deleted file mode 100644
index 3d3226db6a52..000000000000
--- a/pkgs/applications/graphics/image_optim/Gemfile.lock
+++ /dev/null
@@ -1,23 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    exifr (1.4.1)
-    fspath (3.1.2)
-    image_optim (0.31.4)
-      exifr (~> 1.2, >= 1.2.2)
-      fspath (~> 3.0)
-      image_size (>= 1.5, < 4)
-      in_threads (~> 1.3)
-      progress (~> 3.0, >= 3.0.1)
-    image_size (3.4.0)
-    in_threads (1.6.0)
-    progress (3.6.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  image_optim
-
-BUNDLED WITH
-   2.5.22
diff --git a/pkgs/applications/graphics/image_optim/default.nix b/pkgs/applications/graphics/image_optim/default.nix
deleted file mode 100644
index 28d8b62a1864..000000000000
--- a/pkgs/applications/graphics/image_optim/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-  makeWrapper,
-  withPngcrush ? true,
-  pngcrush,
-  withPngout ? false,
-  pngout, # disabled by default because it's unfree
-  withAdvpng ? true,
-  advancecomp,
-  withOptipng ? true,
-  optipng,
-  withPngquant ? true,
-  pngquant,
-  withOxipng ? true,
-  oxipng,
-  withJhead ? true,
-  jhead,
-  withJpegoptim ? true,
-  jpegoptim,
-  withJpegrecompress ? true,
-  jpeg-archive,
-  withJpegtran ? true,
-  libjpeg,
-  withGifsicle ? true,
-  gifsicle,
-  withSvgo ? true,
-  svgo,
-}:
-
-let
-  optionalDepsPath =
-    lib.optional withPngcrush pngcrush
-    ++ lib.optional withPngout pngout
-    ++ lib.optional withAdvpng advancecomp
-    ++ lib.optional withOptipng optipng
-    ++ lib.optional withPngquant pngquant
-    ++ lib.optional withOxipng oxipng
-    ++ lib.optional withJhead jhead
-    ++ lib.optional withJpegoptim jpegoptim
-    ++ lib.optional withJpegrecompress jpeg-archive
-    ++ lib.optional withJpegtran libjpeg
-    ++ lib.optional withGifsicle gifsicle
-    ++ lib.optional withSvgo svgo;
-
-  disabledWorkersFlags =
-    lib.optional (!withPngcrush) "--no-pngcrush"
-    ++ lib.optional (!withPngout) "--no-pngout"
-    ++ lib.optional (!withAdvpng) "--no-advpng"
-    ++ lib.optional (!withOptipng) "--no-optipng"
-    ++ lib.optional (!withPngquant) "--no-pngquant"
-    ++ lib.optional (!withOxipng) "--no-oxipng"
-    ++ lib.optional (!withJhead) "--no-jhead"
-    ++ lib.optional (!withJpegoptim) "--no-jpegoptim"
-    ++ lib.optional (!withJpegrecompress) "--no-jpegrecompress"
-    ++ lib.optional (!withJpegtran) "--no-jpegtran"
-    ++ lib.optional (!withGifsicle) "--no-gifsicle"
-    ++ lib.optional (!withSvgo) "--no-svgo";
-in
-
-bundlerApp {
-  pname = "image_optim";
-  gemdir = ./.;
-
-  exes = [ "image_optim" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/image_optim \
-      --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath optionalDepsPath)} \
-      --add-flags "${lib.concatStringsSep " " disabledWorkersFlags}"
-  '';
-
-  passthru.updateScript = bundlerUpdateScript "image_optim";
-
-  meta = with lib; {
-    description = "Optimize images using multiple utilities";
-    longDescription = ''
-      Command line tool and ruby interface to optimize (lossless compress,
-      optionally lossy) jpeg, png, gif and svg images using external utilities
-      (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegrescan,
-      jpegtran, optipng, oxipng, pngcrush, pngout, pngquant, svgo)
-    '';
-    homepage = "https://github.com/toy/image_optim";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      nicknovitski
-    ];
-    platforms = platforms.all;
-    mainProgram = "image_optim";
-  };
-}
diff --git a/pkgs/applications/graphics/image_optim/gemset.nix b/pkgs/applications/graphics/image_optim/gemset.nix
deleted file mode 100644
index dc819eefa1ea..000000000000
--- a/pkgs/applications/graphics/image_optim/gemset.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  exifr = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "155qqhai5z2742aqa4mwkxmqrpcv48siqz55rcx79wvgdg6790vn";
-      type = "gem";
-    };
-    version = "1.4.1";
-  };
-  fspath = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xcxikkrjv8ws328nn5ax5pyfjs8pn7djg1hks7qyb3yp6prpb5m";
-      type = "gem";
-    };
-    version = "3.1.2";
-  };
-  image_optim = {
-    dependencies = [
-      "exifr"
-      "fspath"
-      "image_size"
-      "in_threads"
-      "progress"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h3n8x1rlxz4mkk49lij22x1nn0qk5cvir3fsj4x3s382a4x1zsv";
-      type = "gem";
-    };
-    version = "0.31.4";
-  };
-  image_size = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16h2gxxk212mlvphf03x1z1ddb9k3vm0lgsxbvi4fjg77x8q19f6";
-      type = "gem";
-    };
-    version = "3.4.0";
-  };
-  in_threads = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j9132d4g8prjafgdh4pw948j527kr09m2lvylrcd797il9yd9wi";
-      type = "gem";
-    };
-    version = "1.6.0";
-  };
-  progress = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wymdk40cwrqn32gwg1kw94s5p1n0z3n7ma7x1s62gd4vw3d63in";
-      type = "gem";
-    };
-    version = "3.6.0";
-  };
-}
diff --git a/pkgs/by-name/im/image_optim/Gemfile b/pkgs/by-name/im/image_optim/Gemfile
new file mode 100644
index 000000000000..d6a0f13a4c1a
--- /dev/null
+++ b/pkgs/by-name/im/image_optim/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'image_optim'
diff --git a/pkgs/by-name/im/image_optim/Gemfile.lock b/pkgs/by-name/im/image_optim/Gemfile.lock
new file mode 100644
index 000000000000..3d3226db6a52
--- /dev/null
+++ b/pkgs/by-name/im/image_optim/Gemfile.lock
@@ -0,0 +1,23 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    exifr (1.4.1)
+    fspath (3.1.2)
+    image_optim (0.31.4)
+      exifr (~> 1.2, >= 1.2.2)
+      fspath (~> 3.0)
+      image_size (>= 1.5, < 4)
+      in_threads (~> 1.3)
+      progress (~> 3.0, >= 3.0.1)
+    image_size (3.4.0)
+    in_threads (1.6.0)
+    progress (3.6.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  image_optim
+
+BUNDLED WITH
+   2.5.22
diff --git a/pkgs/by-name/im/image_optim/gemset.nix b/pkgs/by-name/im/image_optim/gemset.nix
new file mode 100644
index 000000000000..dc819eefa1ea
--- /dev/null
+++ b/pkgs/by-name/im/image_optim/gemset.nix
@@ -0,0 +1,69 @@
+{
+  exifr = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "155qqhai5z2742aqa4mwkxmqrpcv48siqz55rcx79wvgdg6790vn";
+      type = "gem";
+    };
+    version = "1.4.1";
+  };
+  fspath = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xcxikkrjv8ws328nn5ax5pyfjs8pn7djg1hks7qyb3yp6prpb5m";
+      type = "gem";
+    };
+    version = "3.1.2";
+  };
+  image_optim = {
+    dependencies = [
+      "exifr"
+      "fspath"
+      "image_size"
+      "in_threads"
+      "progress"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1h3n8x1rlxz4mkk49lij22x1nn0qk5cvir3fsj4x3s382a4x1zsv";
+      type = "gem";
+    };
+    version = "0.31.4";
+  };
+  image_size = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16h2gxxk212mlvphf03x1z1ddb9k3vm0lgsxbvi4fjg77x8q19f6";
+      type = "gem";
+    };
+    version = "3.4.0";
+  };
+  in_threads = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j9132d4g8prjafgdh4pw948j527kr09m2lvylrcd797il9yd9wi";
+      type = "gem";
+    };
+    version = "1.6.0";
+  };
+  progress = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wymdk40cwrqn32gwg1kw94s5p1n0z3n7ma7x1s62gd4vw3d63in";
+      type = "gem";
+    };
+    version = "3.6.0";
+  };
+}
diff --git a/pkgs/by-name/im/image_optim/package.nix b/pkgs/by-name/im/image_optim/package.nix
new file mode 100644
index 000000000000..28d8b62a1864
--- /dev/null
+++ b/pkgs/by-name/im/image_optim/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+  makeWrapper,
+  withPngcrush ? true,
+  pngcrush,
+  withPngout ? false,
+  pngout, # disabled by default because it's unfree
+  withAdvpng ? true,
+  advancecomp,
+  withOptipng ? true,
+  optipng,
+  withPngquant ? true,
+  pngquant,
+  withOxipng ? true,
+  oxipng,
+  withJhead ? true,
+  jhead,
+  withJpegoptim ? true,
+  jpegoptim,
+  withJpegrecompress ? true,
+  jpeg-archive,
+  withJpegtran ? true,
+  libjpeg,
+  withGifsicle ? true,
+  gifsicle,
+  withSvgo ? true,
+  svgo,
+}:
+
+let
+  optionalDepsPath =
+    lib.optional withPngcrush pngcrush
+    ++ lib.optional withPngout pngout
+    ++ lib.optional withAdvpng advancecomp
+    ++ lib.optional withOptipng optipng
+    ++ lib.optional withPngquant pngquant
+    ++ lib.optional withOxipng oxipng
+    ++ lib.optional withJhead jhead
+    ++ lib.optional withJpegoptim jpegoptim
+    ++ lib.optional withJpegrecompress jpeg-archive
+    ++ lib.optional withJpegtran libjpeg
+    ++ lib.optional withGifsicle gifsicle
+    ++ lib.optional withSvgo svgo;
+
+  disabledWorkersFlags =
+    lib.optional (!withPngcrush) "--no-pngcrush"
+    ++ lib.optional (!withPngout) "--no-pngout"
+    ++ lib.optional (!withAdvpng) "--no-advpng"
+    ++ lib.optional (!withOptipng) "--no-optipng"
+    ++ lib.optional (!withPngquant) "--no-pngquant"
+    ++ lib.optional (!withOxipng) "--no-oxipng"
+    ++ lib.optional (!withJhead) "--no-jhead"
+    ++ lib.optional (!withJpegoptim) "--no-jpegoptim"
+    ++ lib.optional (!withJpegrecompress) "--no-jpegrecompress"
+    ++ lib.optional (!withJpegtran) "--no-jpegtran"
+    ++ lib.optional (!withGifsicle) "--no-gifsicle"
+    ++ lib.optional (!withSvgo) "--no-svgo";
+in
+
+bundlerApp {
+  pname = "image_optim";
+  gemdir = ./.;
+
+  exes = [ "image_optim" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/image_optim \
+      --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath optionalDepsPath)} \
+      --add-flags "${lib.concatStringsSep " " disabledWorkersFlags}"
+  '';
+
+  passthru.updateScript = bundlerUpdateScript "image_optim";
+
+  meta = with lib; {
+    description = "Optimize images using multiple utilities";
+    longDescription = ''
+      Command line tool and ruby interface to optimize (lossless compress,
+      optionally lossy) jpeg, png, gif and svg images using external utilities
+      (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegrescan,
+      jpegtran, optipng, oxipng, pngcrush, pngout, pngquant, svgo)
+    '';
+    homepage = "https://github.com/toy/image_optim";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      nicknovitski
+    ];
+    platforms = platforms.all;
+    mainProgram = "image_optim";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fde10b631cc0..c4d5fa59545f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13980,8 +13980,6 @@ with pkgs;
 
   hjson = with python3Packages; toPythonApplication hjson;
 
-  image_optim = callPackage ../applications/graphics/image_optim { };
-
   libjack2 = jack2.override { prefix = "lib"; };
 
   jack_autoconnect = jack-autoconnect;
