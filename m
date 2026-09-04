From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r128gain: drop
Date: Fri, 04 Sep 2026 08:06:49 +0000
Message-ID: <559792.patch.f6e3d98fb9af@nixpkgs.nixlore.dev>
In-Reply-To: <559792@nixpkgs.nixlore.dev>
References: <559792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559792/commits/f6e3d98fb9af8635f59099ac66c24d2f3f736741
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends rsgain instead: https://github.com/desbma/r128gain
---
 .../by-name/r1/r128gain/ffmpeg-location.patch | 31 ----------
 pkgs/by-name/r1/r128gain/package.nix          | 59 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/r1/r128gain/ffmpeg-location.patch
 delete mode 100644 pkgs/by-name/r1/r128gain/package.nix

diff --git a/pkgs/by-name/r1/r128gain/ffmpeg-location.patch b/pkgs/by-name/r1/r128gain/ffmpeg-location.patch
deleted file mode 100644
index 53d755cdae41..000000000000
--- a/pkgs/by-name/r1/r128gain/ffmpeg-location.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/r128gain/__init__.py b/r128gain/__init__.py
-index 79a5cbd..d8f13ba 100755
---- a/r128gain/__init__.py
-+++ b/r128gain/__init__.py
-@@ -86,7 +86,7 @@ def get_ffmpeg_lib_versions(ffmpeg_path: Optional[str] = None) -> Dict[str, int]
-     Example: 0x3040100 for FFmpeg 3.4.1
-     """
-     r = collections.OrderedDict()
--    cmd = (ffmpeg_path or "ffmpeg", "-version")
-+    cmd = (ffmpeg_path or "@ffmpeg@/bin/ffmpeg", "-version")
-     output_str = subprocess.run(cmd, check=True, stdout=subprocess.PIPE, universal_newlines=True).stdout
-     output_lines = output_str.splitlines()
-     lib_version_regex = re.compile(r"^\s*(lib[a-z]+)\s+([0-9]+).\s*([0-9]+).\s*([0-9]+)\s+")
-@@ -194,7 +194,7 @@ def get_r128_loudness(  # noqa: C901
-         ffmpeg.output(*output_streams, os.devnull, **additional_ffmpeg_args, f="null").global_args(
-             "-hide_banner", "-nostats"
-         ),
--        cmd=ffmpeg_path or "ffmpeg",
-+        cmd=ffmpeg_path or "@ffmpeg@/bin/ffmpeg",
-     )
- 
-     # run
-@@ -885,7 +885,7 @@ def cl_main() -> None:
-     arg_parser.add_argument(
-         "-f",
-         "--ffmpeg-path",
--        default=shutil.which("ffmpeg"),
-+        default="@ffmpeg@/bin/ffmpeg",
-         help="""Full file path of ffmpeg executable (only needed if not in PATH).
-                 If not specified, autodetect""",
-     )
diff --git a/pkgs/by-name/r1/r128gain/package.nix b/pkgs/by-name/r1/r128gain/package.nix
deleted file mode 100644
index 52cae665e434..000000000000
--- a/pkgs/by-name/r1/r128gain/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  replaceVars,
-  ffmpeg,
-  python3Packages,
-  sox,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "r128gain";
-  version = "1.0.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "desbma";
-    repo = "r128gain";
-    rev = finalAttrs.version;
-    sha256 = "sha256-JyKacDqjIKTNl2GjbJPkgbakF8HR4Jd4czAtOaemDH8=";
-  };
-
-  patches = [
-    (replaceVars ./ffmpeg-location.patch {
-      inherit ffmpeg;
-    })
-  ];
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    crcmod
-    ffmpeg-python
-    mutagen
-    tqdm
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    requests
-    sox
-  ];
-
-  # Testing downloads media files for testing, which requires the
-  # sandbox to be disabled.
-  doCheck = false;
-
-  pythonImportsCheck = [ "r128gain" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Fast audio loudness scanner & tagger (ReplayGain v2 / R128)";
-    mainProgram = "r128gain";
-    homepage = "https://github.com/desbma/r128gain";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..0f6f69f36579 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2165,6 +2165,7 @@ mapAliases {
   qutebrowser-qt5 = lib.warnOnInstantiate "'qutebrowser-qt5' has been removed as it depended on vulnerable and outdated qt5 webengine" qutebrowser; # Added 2026-01-14
   qv2ray = throw "'qv2ray' has been removed as it was unmaintained"; # Added 2025-06-03
   r0vm = throw "'r0vm' has been removed as the binary is provided by 'cargo-risczero'"; # Added 2026-03-25
+  r128gain = throw "'r128gain' has been removed. Use 'rsgain' instead."; # Added 2026-09-04
   ra-multiplex = lib.warnOnInstantiate "'ra-multiplex' has been renamed to/replaced by 'lspmux'" lspmux; # Added 2025-10-27
   rabbit = throw "'rabbit' has been renamed to/replaced by 'rabbit-ng'"; # Added 2026-02-18
   radiance = throw "'radiance' has been removed as it was broken for a long time"; # Added 2026-01-02
