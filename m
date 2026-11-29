From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahk_x11: rename to ahk-x11, use strictDeps and structuredAttrs
Date: Sun, 29 Nov 2026 19:49:53 +0000
Message-ID: <595191.patch.f5e033c2a20d@nixpkgs.nixlore.dev>
In-Reply-To: <595191@nixpkgs.nixlore.dev>
References: <595191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595191/commits/f5e033c2a20d0f93123356e50d548d49be61989d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahk-x11/adjust.patch |  58 +++++++++++++
 pkgs/by-name/ah/ahk-x11/package.nix  | 117 +++++++++++++++++++++++++++
 pkgs/by-name/ah/ahk-x11/shards.nix   |  62 ++++++++++++++
 pkgs/by-name/ah/ahk_x11/adjust.patch |  58 -------------
 pkgs/by-name/ah/ahk_x11/package.nix  | 114 --------------------------
 pkgs/by-name/ah/ahk_x11/shards.nix   |  62 --------------
 pkgs/top-level/aliases.nix           |   1 +
 7 files changed, 238 insertions(+), 234 deletions(-)
 create mode 100644 pkgs/by-name/ah/ahk-x11/adjust.patch
 create mode 100644 pkgs/by-name/ah/ahk-x11/package.nix
 create mode 100644 pkgs/by-name/ah/ahk-x11/shards.nix
 delete mode 100644 pkgs/by-name/ah/ahk_x11/adjust.patch
 delete mode 100644 pkgs/by-name/ah/ahk_x11/package.nix
 delete mode 100644 pkgs/by-name/ah/ahk_x11/shards.nix

diff --git a/pkgs/by-name/ah/ahk-x11/adjust.patch b/pkgs/by-name/ah/ahk-x11/adjust.patch
new file mode 100644
index 000000000000..23349b3b4cf4
--- /dev/null
+++ b/pkgs/by-name/ah/ahk-x11/adjust.patch
@@ -0,0 +1,58 @@
+diff --git a/Makefile b/Makefile
+index 8b54a8b..6522293 100644
+--- a/Makefile
++++ b/Makefile
+@@ -60,7 +60,6 @@ xdotool/libxdo.a: xdotool/.git
+ 	$(MAKE) -C xdotool libxdo.a
+ 
+ lib/configured:
+-	shards install --frozen
+ 	./bin/gi-crystal
+ # TODO: can be fixed in application code?
+ 	sed -i -E 's/private getter xdo_p/getter xdo_p/' lib/x_do/src/x_do.cr
+@@ -71,7 +70,7 @@ lib/configured:
+ test-appimage: ahk_x11.AppImage
+ 	./ahk_x11.AppImage tests.ahk
+ test-dev: bin/ahk_x11
+-	./bin/ahk_x11 tests.ahk
++	XDG_CACHE_HOME=${TMPDIR} HOME=${TMPDIR} xvfb-run --auto-display openbox --startup "./bin/ahk_x11 tests.ahk"
+ 
+ clean:
+ 	rm -rf ahk_x11.AppImage bin/ahk_x11 bin/ahk_x11.dev linuxdeploy-plugin-gtk.sh linuxdeploy-x86_64.AppImage lib
+diff --git a/src/ahk_x11.cr b/src/ahk_x11.cr
+index 16777d8..b4d96e1 100644
+--- a/src/ahk_x11.cr
++++ b/src/ahk_x11.cr
+@@ -67,14 +67,12 @@ version = {{ read_file("./shard.yml").split("\n")[1][9..] }}
+ lines = Compiler.new.extract.try &.split('\n')
+ is_compiled = !! lines
+ if ! lines
+-	# Only needed for installer script, this can't (yet) really be part of ahk code. TODO: rm on exit
+-	File.write("/tmp/tmp_ahk_x11_logo.png", logo_blob)
+ 	if ARGV[0]?
+ 		if ARGV[0] == "-v" || ARGV[0] == "--version"
+ 			puts "AHK_X11 version: #{version}\nTargets to partially implement Classic Windows AutoHotkey specification: v1.0.24 (2004). AutoHotkey is a scripting language."
+ 			::exit
+ 		elsif ARGV[0] == "-h" || ARGV[0] == "--help"
+-			puts "AHK_X11 is a Linux implementation for AutoHotkey classic version 1.0.24 (2004). Internal version: #{version}. Full up to date documentation can be found at https://phil294.github.io/AHK_X11/.\n\nPossible methods of invocation:\n\nahk_x11.AppImage \"path to script.ahk\"\nahk_x11.AppImage <<< $'MsgBox, 1\\nMsgBox, 2'\nahk_x11.AppImage --repl\nahk_x11.AppImage --windowspy\nahk_x11.AppImage --compile \"path to script.ahk\" \"optional: output executable file path\"\n\nAlternatively, just run the program without arguments to open the graphical installer. Once installed, you should be able to run and/or compile any .ahk file in your file manager by selecting it from the right click context menu."
++			puts "AHK_X11 is a Linux implementation for AutoHotkey classic version 1.0.24 (2004). Internal version: #{version}. Full up to date documentation can be found at https://phil294.github.io/AHK_X11/.\n\nPossible methods of invocation:\n\nahk_x11 \"path to script.ahk\"\nahk_x11 <<< $'MsgBox, 1\\nMsgBox, 2'\nahk_x11 --repl\nahk_x11 --windowspy\nahk_x11 --compile \"path to script.ahk\" \"optional: output executable file path\"\n\nAlternatively, you should be able to run and/or compile any .ahk file in your file manager by selecting it from the right click context menu."
+ 			::exit
+ 		elsif ARGV[0] == "--repl"
+ 			lines = ["#Persistent"]
+@@ -101,7 +99,8 @@ if ! lines
+ 		if stdin
+ 			lines = stdin.split('\n')
+ 		else
+-			lines = {{ read_file("./src/installer.ahk").split("\n") }}
++			puts "Use -h for help."
++			::exit 1
+ 		end
+ 	end
+ end
+@@ -120,4 +119,4 @@ rescue e : Run::RuntimeException
+ 	build_error e
+ end
+ 
+-sleep # exiting is completely handled in runner
+\ No newline at end of file
++sleep # exiting is completely handled in runner
diff --git a/pkgs/by-name/ah/ahk-x11/package.nix b/pkgs/by-name/ah/ahk-x11/package.nix
new file mode 100644
index 000000000000..b167140dabd0
--- /dev/null
+++ b/pkgs/by-name/ah/ahk-x11/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  fetchFromGitHub,
+  crystal_1_19,
+  copyDesktopItems,
+  gtk3,
+  libxkbcommon,
+  libxinerama,
+  libxtst,
+  libxext,
+  libxi,
+  libnotify,
+  gobject-introspection, # needed to build gi-crystal
+  openbox,
+  xvfb-run,
+  xdotool,
+  nix-update-script,
+  versionCheckHook,
+
+  buildDevTarget ? false, # the dev version prints debug info
+}:
+
+# NOTICE: AHK_X11 from this package does not support compiling scripts into portable executables.
+let
+  pname = "ahk-x11";
+  version = "1.0.7";
+  # Pinning to Crystal 1.19.x since ahk_x11 crashes with segmentation
+  # fault when built using >=1.20.0
+  # Refernce: https://github.com/phil294/AHK_X11/pull/127
+  crystal = crystal_1_19;
+in
+crystal.buildCrystalPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "phil294";
+    repo = "AHK_X11";
+    tag = version;
+    hash = "sha256-VuqLlRgNyF6/4aVq1sNlVjOMih0TdHXbr0CqhA4QT6Y=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Fix build problems and the following UX problem:
+  # Without this patch, the binary launches a graphical installer GUI that is useless with system-wide installation.
+  # With this patch, it prompts to use -h for help.
+  patches = [ ./adjust.patch ];
+
+  shardsFile = ./shards.nix;
+  copyShardDeps = true;
+
+  preBuild = ''
+    mkdir bin
+    cd lib/gi-crystal
+    shards build -Dpreview_mt --release --no-debug
+    cd ../..
+    cp lib/gi-crystal/bin/gi-crystal bin
+  '';
+
+  postBuild = lib.optionalString buildDevTarget ''
+    mv bin/ahk_x11.dev bin/ahk_x11
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  postInstall = ''
+    install -Dm644 -t $out/share/licenses/ahk_x11/ LICENSE
+    install -Dm644 -t $out/share/icons/hicolor/48x48/apps/ assets/ahk_x11.png
+    install -Dm644 -t $out/share/applications/ assets/*.desktop
+    install -Dm644 assets/ahk_x11-mime.xml $out/share/mime/packages/ahk_x11.xml
+  '';
+
+  buildInputs = [
+    gtk3
+    libxkbcommon
+    libxinerama
+    libxtst
+    libxext
+    libxi
+    libnotify
+  ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    gobject-introspection
+  ];
+  nativeCheckInputs = [
+    xvfb-run
+    openbox
+    xdotool
+  ];
+
+  buildTargets = if buildDevTarget then "bin/ahk_x11.dev" else "bin/ahk_x11";
+  checkTarget = "test-dev";
+
+  # The tests fail with AtSpi failure. This means it lacks assistive technologies:
+  # https://github.com/phil294/AHK_X11?tab=readme-ov-file#accessibility
+  # I don't know how to fix it for xvfb and openbox.
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "AutoHotkey for X11";
+    homepage = "https://phil294.github.io/AHK_X11";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ahk_x11";
+  };
+}
diff --git a/pkgs/by-name/ah/ahk-x11/shards.nix b/pkgs/by-name/ah/ahk-x11/shards.nix
new file mode 100644
index 000000000000..a33b1c0d874c
--- /dev/null
+++ b/pkgs/by-name/ah/ahk-x11/shards.nix
@@ -0,0 +1,62 @@
+{
+  "atspi" = {
+    url = "https://github.com/phil294/atspi.cr.git";
+    rev = "7aec8d3604313da415e54e654c1dc6b33ae05d8d";
+    sha256 = "1r6k9f00a2y406hqsgq0r58zlfmg3xbzqjmfh93nwqs4m6h0shml";
+  };
+  "cron_parser" = {
+    url = "https://github.com/kostya/cron_parser.git";
+    rev = "v0.4.0";
+    sha256 = "17fgg2nvyx99v05l10h6cnxfr7swz8yaxhmnk4l47kg2spi8w90a";
+  };
+  "future" = {
+    url = "https://github.com/crystal-community/future.cr.git";
+    rev = "v1.0.0";
+    sha256 = "1mji2djkrf4vxgs432kgkzxx54ybzk636789k2vsws3sf14l74i8";
+  };
+  "gi-crystal" = {
+    url = "https://github.com/hugopl/gi-crystal.git";
+    rev = "v0.23.0";
+    sha256 = "0ykb7sy62036brix12sj416h6gx85liq2kivwkh2cmf71lk02cqr";
+  };
+  "gtk3" = {
+    url = "https://github.com/phil294/gtk3.cr.git";
+    rev = "3e6cdc45c1c39d82c215b4cdf0bbb9b5598460e1";
+    sha256 = "0x25p85kp2f6gbsi36nyddhji7mmmqa7v4xs18bddf3kbgh72nw3";
+  };
+  "harfbuzz" = {
+    url = "https://github.com/hugopl/harfbuzz.cr.git";
+    rev = "v0.2.1";
+    sha256 = "08zx5q1mm1h4lzfr38dk8nk7mx1y955zdjl6n48rl619bc1ywdpg";
+  };
+  "notify" = {
+    url = "https://github.com/phil294/notify.cr.git";
+    rev = "0c9880e6169e09f0db1cb40432e0b76651d15ad3";
+    sha256 = "1waasvhx4n817d8gqk3fza4ac4a9d71f80cfii5dbh2aqzhqf070";
+  };
+  "pango" = {
+    url = "https://github.com/hugopl/pango.cr.git";
+    rev = "v0.3.1";
+    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
+  };
+  "tasker" = {
+    url = "https://github.com/spider-gazelle/tasker.git";
+    rev = "v2.1.4";
+    sha256 = "0254sl279nrw5nz43dz5gm89ah1zrw5bvxfma81navpx5gfg9pyb";
+  };
+  "x11" = {
+    url = "https://github.com/phil294/x11-cr.git";
+    rev = "5a937d647d8eac29106602fcdeb161a78eb3d59d";
+    sha256 = "11rflkxrg1dl5c80llwan4qs47ir7w7lgqdmhy2z907kxbrfkznr";
+  };
+  "x_do" = {
+    url = "https://github.com/phil294/x_do.cr.git";
+    rev = "94f755a4f18a9a9820e9738b371cbe6b49731926";
+    sha256 = "099mrhyb8kly6isk7xr1mzxbxfm4xizmyyw2ylmlx4ywynz9iyl6";
+  };
+  "xtst" = {
+    url = "https://github.com/phil294/xtst-cr.git";
+    rev = "f731b708e1789d039258ecd62f7b0d1107a00b78";
+    sha256 = "1vhzn1ck7ifkvhw5f9kpljsa278va039wa6f3hhd8w6gr2zqvzk8";
+  };
+}
diff --git a/pkgs/by-name/ah/ahk_x11/adjust.patch b/pkgs/by-name/ah/ahk_x11/adjust.patch
deleted file mode 100644
index 23349b3b4cf4..000000000000
--- a/pkgs/by-name/ah/ahk_x11/adjust.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 8b54a8b..6522293 100644
---- a/Makefile
-+++ b/Makefile
-@@ -60,7 +60,6 @@ xdotool/libxdo.a: xdotool/.git
- 	$(MAKE) -C xdotool libxdo.a
- 
- lib/configured:
--	shards install --frozen
- 	./bin/gi-crystal
- # TODO: can be fixed in application code?
- 	sed -i -E 's/private getter xdo_p/getter xdo_p/' lib/x_do/src/x_do.cr
-@@ -71,7 +70,7 @@ lib/configured:
- test-appimage: ahk_x11.AppImage
- 	./ahk_x11.AppImage tests.ahk
- test-dev: bin/ahk_x11
--	./bin/ahk_x11 tests.ahk
-+	XDG_CACHE_HOME=${TMPDIR} HOME=${TMPDIR} xvfb-run --auto-display openbox --startup "./bin/ahk_x11 tests.ahk"
- 
- clean:
- 	rm -rf ahk_x11.AppImage bin/ahk_x11 bin/ahk_x11.dev linuxdeploy-plugin-gtk.sh linuxdeploy-x86_64.AppImage lib
-diff --git a/src/ahk_x11.cr b/src/ahk_x11.cr
-index 16777d8..b4d96e1 100644
---- a/src/ahk_x11.cr
-+++ b/src/ahk_x11.cr
-@@ -67,14 +67,12 @@ version = {{ read_file("./shard.yml").split("\n")[1][9..] }}
- lines = Compiler.new.extract.try &.split('\n')
- is_compiled = !! lines
- if ! lines
--	# Only needed for installer script, this can't (yet) really be part of ahk code. TODO: rm on exit
--	File.write("/tmp/tmp_ahk_x11_logo.png", logo_blob)
- 	if ARGV[0]?
- 		if ARGV[0] == "-v" || ARGV[0] == "--version"
- 			puts "AHK_X11 version: #{version}\nTargets to partially implement Classic Windows AutoHotkey specification: v1.0.24 (2004). AutoHotkey is a scripting language."
- 			::exit
- 		elsif ARGV[0] == "-h" || ARGV[0] == "--help"
--			puts "AHK_X11 is a Linux implementation for AutoHotkey classic version 1.0.24 (2004). Internal version: #{version}. Full up to date documentation can be found at https://phil294.github.io/AHK_X11/.\n\nPossible methods of invocation:\n\nahk_x11.AppImage \"path to script.ahk\"\nahk_x11.AppImage <<< $'MsgBox, 1\\nMsgBox, 2'\nahk_x11.AppImage --repl\nahk_x11.AppImage --windowspy\nahk_x11.AppImage --compile \"path to script.ahk\" \"optional: output executable file path\"\n\nAlternatively, just run the program without arguments to open the graphical installer. Once installed, you should be able to run and/or compile any .ahk file in your file manager by selecting it from the right click context menu."
-+			puts "AHK_X11 is a Linux implementation for AutoHotkey classic version 1.0.24 (2004). Internal version: #{version}. Full up to date documentation can be found at https://phil294.github.io/AHK_X11/.\n\nPossible methods of invocation:\n\nahk_x11 \"path to script.ahk\"\nahk_x11 <<< $'MsgBox, 1\\nMsgBox, 2'\nahk_x11 --repl\nahk_x11 --windowspy\nahk_x11 --compile \"path to script.ahk\" \"optional: output executable file path\"\n\nAlternatively, you should be able to run and/or compile any .ahk file in your file manager by selecting it from the right click context menu."
- 			::exit
- 		elsif ARGV[0] == "--repl"
- 			lines = ["#Persistent"]
-@@ -101,7 +99,8 @@ if ! lines
- 		if stdin
- 			lines = stdin.split('\n')
- 		else
--			lines = {{ read_file("./src/installer.ahk").split("\n") }}
-+			puts "Use -h for help."
-+			::exit 1
- 		end
- 	end
- end
-@@ -120,4 +119,4 @@ rescue e : Run::RuntimeException
- 	build_error e
- end
- 
--sleep # exiting is completely handled in runner
-\ No newline at end of file
-+sleep # exiting is completely handled in runner
diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
deleted file mode 100644
index 90e502acc936..000000000000
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  crystal_1_19,
-  copyDesktopItems,
-  gtk3,
-  libxkbcommon,
-  libxinerama,
-  libxtst,
-  libxext,
-  libxi,
-  libnotify,
-  gobject-introspection, # needed to build gi-crystal
-  openbox,
-  xvfb-run,
-  xdotool,
-  nix-update-script,
-  versionCheckHook,
-
-  buildDevTarget ? false, # the dev version prints debug info
-}:
-
-# NOTICE: AHK_X11 from this package does not support compiling scripts into portable executables.
-let
-  pname = "ahk_x11";
-  version = "1.0.7";
-  # Pinning to Crystal 1.19.x since ahk_x11 crashes with segmentation
-  # fault when built using >=1.20.0
-  # Refernce: https://github.com/phil294/AHK_X11/pull/127
-  crystal = crystal_1_19;
-in
-crystal.buildCrystalPackage {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "phil294";
-    repo = "AHK_X11";
-    tag = version;
-    hash = "sha256-VuqLlRgNyF6/4aVq1sNlVjOMih0TdHXbr0CqhA4QT6Y=";
-    fetchSubmodules = true;
-  };
-
-  # Fix build problems and the following UX problem:
-  # Without this patch, the binary launches a graphical installer GUI that is useless with system-wide installation.
-  # With this patch, it prompts to use -h for help.
-  patches = [ ./adjust.patch ];
-
-  shardsFile = ./shards.nix;
-  copyShardDeps = true;
-
-  preBuild = ''
-    mkdir bin
-    cd lib/gi-crystal
-    shards build -Dpreview_mt --release --no-debug
-    cd ../..
-    cp lib/gi-crystal/bin/gi-crystal bin
-  '';
-
-  postBuild = lib.optionalString buildDevTarget ''
-    mv bin/ahk_x11.dev bin/ahk_x11
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
-
-  postInstall = ''
-    install -Dm644 -t $out/share/licenses/ahk_x11/ LICENSE
-    install -Dm644 -t $out/share/icons/hicolor/48x48/apps/ assets/ahk_x11.png
-    install -Dm644 -t $out/share/applications/ assets/*.desktop
-    install -Dm644 assets/ahk_x11-mime.xml $out/share/mime/packages/ahk_x11.xml
-  '';
-
-  buildInputs = [
-    gtk3
-    libxkbcommon
-    libxinerama
-    libxtst
-    libxext
-    libxi
-    libnotify
-  ];
-  nativeBuildInputs = [
-    copyDesktopItems
-    gobject-introspection
-  ];
-  nativeCheckInputs = [
-    xvfb-run
-    openbox
-    xdotool
-  ];
-
-  buildTargets = if buildDevTarget then "bin/ahk_x11.dev" else "bin/ahk_x11";
-  checkTarget = "test-dev";
-
-  # The tests fail with AtSpi failure. This means it lacks assistive technologies:
-  # https://github.com/phil294/AHK_X11?tab=readme-ov-file#accessibility
-  # I don't know how to fix it for xvfb and openbox.
-  doCheck = false;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "AutoHotkey for X11";
-    homepage = "https://phil294.github.io/AHK_X11";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ulysseszhan ];
-    platforms = lib.platforms.linux;
-    mainProgram = "ahk_x11";
-  };
-}
diff --git a/pkgs/by-name/ah/ahk_x11/shards.nix b/pkgs/by-name/ah/ahk_x11/shards.nix
deleted file mode 100644
index a33b1c0d874c..000000000000
--- a/pkgs/by-name/ah/ahk_x11/shards.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  "atspi" = {
-    url = "https://github.com/phil294/atspi.cr.git";
-    rev = "7aec8d3604313da415e54e654c1dc6b33ae05d8d";
-    sha256 = "1r6k9f00a2y406hqsgq0r58zlfmg3xbzqjmfh93nwqs4m6h0shml";
-  };
-  "cron_parser" = {
-    url = "https://github.com/kostya/cron_parser.git";
-    rev = "v0.4.0";
-    sha256 = "17fgg2nvyx99v05l10h6cnxfr7swz8yaxhmnk4l47kg2spi8w90a";
-  };
-  "future" = {
-    url = "https://github.com/crystal-community/future.cr.git";
-    rev = "v1.0.0";
-    sha256 = "1mji2djkrf4vxgs432kgkzxx54ybzk636789k2vsws3sf14l74i8";
-  };
-  "gi-crystal" = {
-    url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.23.0";
-    sha256 = "0ykb7sy62036brix12sj416h6gx85liq2kivwkh2cmf71lk02cqr";
-  };
-  "gtk3" = {
-    url = "https://github.com/phil294/gtk3.cr.git";
-    rev = "3e6cdc45c1c39d82c215b4cdf0bbb9b5598460e1";
-    sha256 = "0x25p85kp2f6gbsi36nyddhji7mmmqa7v4xs18bddf3kbgh72nw3";
-  };
-  "harfbuzz" = {
-    url = "https://github.com/hugopl/harfbuzz.cr.git";
-    rev = "v0.2.1";
-    sha256 = "08zx5q1mm1h4lzfr38dk8nk7mx1y955zdjl6n48rl619bc1ywdpg";
-  };
-  "notify" = {
-    url = "https://github.com/phil294/notify.cr.git";
-    rev = "0c9880e6169e09f0db1cb40432e0b76651d15ad3";
-    sha256 = "1waasvhx4n817d8gqk3fza4ac4a9d71f80cfii5dbh2aqzhqf070";
-  };
-  "pango" = {
-    url = "https://github.com/hugopl/pango.cr.git";
-    rev = "v0.3.1";
-    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
-  };
-  "tasker" = {
-    url = "https://github.com/spider-gazelle/tasker.git";
-    rev = "v2.1.4";
-    sha256 = "0254sl279nrw5nz43dz5gm89ah1zrw5bvxfma81navpx5gfg9pyb";
-  };
-  "x11" = {
-    url = "https://github.com/phil294/x11-cr.git";
-    rev = "5a937d647d8eac29106602fcdeb161a78eb3d59d";
-    sha256 = "11rflkxrg1dl5c80llwan4qs47ir7w7lgqdmhy2z907kxbrfkznr";
-  };
-  "x_do" = {
-    url = "https://github.com/phil294/x_do.cr.git";
-    rev = "94f755a4f18a9a9820e9738b371cbe6b49731926";
-    sha256 = "099mrhyb8kly6isk7xr1mzxbxfm4xizmyyw2ylmlx4ywynz9iyl6";
-  };
-  "xtst" = {
-    url = "https://github.com/phil294/xtst-cr.git";
-    rev = "f731b708e1789d039258ecd62f7b0d1107a00b78";
-    sha256 = "1vhzn1ck7ifkvhw5f9kpljsa278va039wa6f3hhd8w6gr2zqvzk8";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e158a8b9842..22a092caef32 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -291,6 +291,7 @@ mapAliases {
   agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
   ags = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
   ags_1 = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
+  ahk_x11 = warnAlias "'ahk_x11' has been renamed to 'ahk-x11'" ahk-x11; # Added 2026-05-20
   ahoviewer = throw "'ahoviewer' has been removed as it was unmaintained upstream and the packaged version depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
