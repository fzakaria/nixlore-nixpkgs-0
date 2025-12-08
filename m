From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydub: ffmpeg-full -> ffmpeg
Date: Mon, 08 Dec 2025 19:43:48 +0000
Message-ID: <469076.patch.0a4142ba91af@nixpkgs.nixlore.dev>
In-Reply-To: <469076@nixpkgs.nixlore.dev>
References: <469076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469076/commits/0a4142ba91af42e72dc00ada7d7a9f8c516d24fc
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg-full.aarch64-darwin fails on Hydra (build 315167080), so it's
not in the binary cache, forcing local builds of pydub and dependents.

Regular ffmpeg provides all required binaries (ffmpeg, ffplay, ffprobe).

Tested: pydub test suite passes (111/113 - 2 unrelated upstream issues).
---
 pkgs/development/python-modules/pydub/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index c69f32832492..55f2b502deb5 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  ffmpeg-full,
+  ffmpeg,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -34,9 +34,9 @@ buildPythonPackage rec {
     })
     # Fix paths to ffmpeg, ffplay and ffprobe
     (replaceVars ./ffmpeg-fix-path.patch {
-      ffmpeg = lib.getExe ffmpeg-full;
-      ffplay = lib.getExe' ffmpeg-full "ffplay";
-      ffprobe = lib.getExe' ffmpeg-full "ffprobe";
+      ffmpeg = lib.getExe ffmpeg;
+      ffplay = lib.getExe' ffmpeg "ffplay";
+      ffprobe = lib.getExe' ffmpeg "ffprobe";
     })
   ];
 
