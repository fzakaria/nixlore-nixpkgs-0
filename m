From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: 8.0.1 -> 8.1.4
Date: Mon, 28 Jul 2025 14:56:12 +0000
Message-ID: <429112.patch.60e22fc17e8f@nixpkgs.nixlore.dev>
In-Reply-To: <429112@nixpkgs.nixlore.dev>
References: <429112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429112/commits/60e22fc17e8f153c6bc3ab764898c14b1f086c5e
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/install_mode_true.patch | 15 ---------------
 pkgs/by-name/ta/tauon/package.nix             |  8 ++------
 2 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tauon/install_mode_true.patch

diff --git a/pkgs/by-name/ta/tauon/install_mode_true.patch b/pkgs/by-name/ta/tauon/install_mode_true.patch
deleted file mode 100644
index e4510e9d2ee1..000000000000
--- a/pkgs/by-name/ta/tauon/install_mode_true.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/tauon/__main__.py b/src/tauon/__main__.py
-index 04691586..e48afa02 100755
---- a/src/tauon/__main__.py
-+++ b/src/tauon/__main__.py
-@@ -115,8 +115,8 @@ def transfer_args_and_exit() -> None:
- if "--no-start" in sys.argv:
- 	transfer_args_and_exit()
- 
--# If we're installed, use home data locations
--install_mode = bool(str(install_directory).startswith(("/opt/", "/usr/", "/app/", "/snap/")) or sys.platform in ("darwin", "win32"))
-+# Nixpkgs install, use home data dirs.
-+install_mode = True
- 
- # Assume that it's a classic Linux install, use standard paths
- if str(install_directory).startswith("/usr/") and Path("/usr/share/TauonMusicBox").is_dir():
diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index d302aa1650b2..bdbf27dc97c0 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -48,14 +48,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "tauon";
-  version = "8.0.1";
+  version = "8.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-m94/zdlJu/u/dchIXhqB47bkl6Uej2hVr8R6RNg8Vaw=";
+    hash = "sha256-AV8B09H/25+2ZOoGux2/A4xP8sBBpRP197JYkS9/awk=";
   };
 
   postUnpack = ''
@@ -66,10 +66,6 @@ python3Packages.buildPythonApplication rec {
     ln -s ${miniaudio.src} source/src/phazor/miniaudio
   '';
 
-  patches = [
-    ./install_mode_true.patch
-  ];
-
   postPatch = ''
     substituteInPlace src/tauon/t_modules/t_phazor.py \
       --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3Packages.python.sitePackages}")'
