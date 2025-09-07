From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-dl-ng: init at 0.33.0
Date: Sun, 07 Sep 2025 21:02:55 +0000
Message-ID: <441046.patch.960f5cf7ee8b@nixpkgs.nixlore.dev>
In-Reply-To: <441046@nixpkgs.nixlore.dev>
References: <441046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441046/commits/960f5cf7ee8b92cd457f4ea0cc9773df34fc6a30
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-dl-ng/package.nix       | 79 +++++++++++++++++++
 .../ti/tidal-dl-ng/use-system-ffmpeg.patch    | 41 ++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/ti/tidal-dl-ng/package.nix
 create mode 100644 pkgs/by-name/ti/tidal-dl-ng/use-system-ffmpeg.patch

diff --git a/pkgs/by-name/ti/tidal-dl-ng/package.nix b/pkgs/by-name/ti/tidal-dl-ng/package.nix
new file mode 100644
index 000000000000..d5cbeb95b506
--- /dev/null
+++ b/pkgs/by-name/ti/tidal-dl-ng/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  replaceVars,
+  ffmpeg-headless,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "tidal-dl-ng";
+  version = "0.33.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "exislow";
+    repo = "tidal-dl-ng";
+    tag = "v${version}";
+    hash = "sha256-zMozgnCy6w25WFwpKyVQiQQe6KT3arme4woOXBkSmqc=";
+  };
+
+  patches = [
+    (replaceVars ./use-system-ffmpeg.patch {
+      ffmpeg = lib.getExe ffmpeg-headless;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tidal_dl_ng/__init__.py \
+      --replace-fail 'url: str = f"https://api.github.com/repos{repo_path}/releases/latest"' 'url = "https://api.github.com/repos/exislow/tidal-dl-ng/releases/latest"'
+  '';
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    ansi2html
+    coloredlogs
+    dataclasses-json
+    m3u8
+    mpegdash
+    mutagen
+    pycryptodome
+    python-ffmpeg
+    rich
+    tidalapi
+    toml
+
+    pathvalidate
+    requests
+    typer
+
+    pyside6
+    pyqtdarktheme
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [
+    "requests"
+    "rich"
+    "typer"
+  ];
+
+  disabledTests = [
+    "test_download_segments_cancellation"
+    "test_download_segments_global_abort"
+  ];
+
+  meta = {
+    description = "Multithreaded TIDAL media downloader";
+    homepage = "https://github.com/exislow/tidal-dl-ng";
+    changelog = "https://github.com/exislow/tidal-dl-ng/releases/tag/v${version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
diff --git a/pkgs/by-name/ti/tidal-dl-ng/use-system-ffmpeg.patch b/pkgs/by-name/ti/tidal-dl-ng/use-system-ffmpeg.patch
new file mode 100644
index 000000000000..f7d7c57440f5
--- /dev/null
+++ b/pkgs/by-name/ti/tidal-dl-ng/use-system-ffmpeg.patch
@@ -0,0 +1,41 @@
+diff --git a/tidal_dl_ng/download.py b/tidal_dl_ng/download.py
+index 40f4976..e94751d 100644
+--- a/tidal_dl_ng/download.py
++++ b/tidal_dl_ng/download.py
+@@ -158,18 +158,6 @@ class Download:
+         self.event_abort = event_abort
+         self.event_run = event_run
+ 
+-        if not self.settings.data.path_binary_ffmpeg and (
+-            self.settings.data.video_convert_mp4 or self.settings.data.extract_flac
+-        ):
+-            self.settings.data.video_convert_mp4 = False
+-            self.settings.data.extract_flac = False
+-
+-            self.fn_logger.error(
+-                "FFmpeg path is not set. Videos can be downloaded but will not be processed. FLAC cannot be "
+-                "extracted from MP4 containers. Make sure FFmpeg is installed. The path to the FFmpeg binary must "
+-                "be set in (`path_binary_ffmpeg`)."
+-            )
+-
+     def _get_media_urls(
+         self,
+         media: Track | Video,
+@@ -1712,7 +1700,7 @@ class Download:
+         self.fn_logger.debug(f"Converting video: {path_file.name} -> {path_file_out.name}")
+ 
+         ffmpeg = (
+-            FFmpeg(executable=self.settings.data.path_binary_ffmpeg)
++            FFmpeg(executable="@ffmpeg@")
+             .option("y")
+             .option("hide_banner")
+             .option("nostdin")
+@@ -1738,7 +1726,7 @@ class Download:
+         path_media_out = path_media_src.with_suffix(AudioExtensions.FLAC)
+ 
+         ffmpeg = (
+-            FFmpeg(executable=self.settings.data.path_binary_ffmpeg)
++            FFmpeg(executable="@ffmpeg@")
+             .option("hide_banner")
+             .option("nostdin")
+             .input(url=path_media_src)
