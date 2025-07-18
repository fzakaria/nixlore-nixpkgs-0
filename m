From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ffmpy: refactor
Date: Fri, 18 Jul 2025 11:16:30 +0000
Message-ID: <426347.patch.b72bcc3aa55a@nixpkgs.nixlore.dev>
In-Reply-To: <426347@nixpkgs.nixlore.dev>
References: <426347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426347/commits/b72bcc3aa55a2945028fbf0b8108e931cc6ac328
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer lib.getExe over hardcoding the ffmpeg binary path,
Move comments out of patches
---
 pkgs/development/python-modules/ffmpy/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
index c5c0a27be5be..884899fc994e 100644
--- a/pkgs/development/python-modules/ffmpy/default.nix
+++ b/pkgs/development/python-modules/ffmpy/default.nix
@@ -25,14 +25,15 @@ buildPythonPackage rec {
   };
 
   postPatch =
+    # Default to store ffmpeg.
     ''
-      # default to store ffmpeg
       substituteInPlace ffmpy/ffmpy.py \
         --replace-fail \
           'executable: str = "ffmpeg",' \
-          'executable: str = "${ffmpeg-headless}/bin/ffmpeg",'
-
-      #  The tests test a mock that does not behave like ffmpeg. If we default to the nix-store ffmpeg they fail.
+          'executable: str = "${lib.getExe ffmpeg-headless}",'
+    ''
+    # The tests test a mock that does not behave like ffmpeg. If we default to the nix-store ffmpeg they fail.
+    + ''
       for fname in tests/*.py; do
         echo >>"$fname" 'FFmpeg.__init__.__defaults__ = ("ffmpeg", *FFmpeg.__init__.__defaults__[1:])'
       done
