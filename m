From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ffmpy: unbreak build with uv-build >=0.8.0
Date: Fri, 18 Jul 2025 11:16:28 +0000
Message-ID: <426347.patch.f079f09337bd@nixpkgs.nixlore.dev>
In-Reply-To: <426347@nixpkgs.nixlore.dev>
References: <426347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426347/commits/f079f09337bd2bccfb8d4aac2917594f95f591ee
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpy/default.nix          | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
index 0ce5cdfc5b99..e6960e89473a 100644
--- a/pkgs/development/python-modules/ffmpy/default.nix
+++ b/pkgs/development/python-modules/ffmpy/default.nix
@@ -24,18 +24,24 @@ buildPythonPackage rec {
     hash = "sha256-U20mBg+428kkka6NY9qc7X8jH8A5bKa++g2+PTn/MYg=";
   };
 
-  postPatch = ''
-    # default to store ffmpeg
-    substituteInPlace ffmpy/ffmpy.py \
-      --replace-fail \
-        'executable: str = "ffmpeg",' \
-        'executable: str = "${ffmpeg-headless}/bin/ffmpeg",'
+  postPatch =
+    ''
+      # default to store ffmpeg
+      substituteInPlace ffmpy/ffmpy.py \
+        --replace-fail \
+          'executable: str = "ffmpeg",' \
+          'executable: str = "${ffmpeg-headless}/bin/ffmpeg",'
 
-    #  The tests test a mock that does not behave like ffmpeg. If we default to the nix-store ffmpeg they fail.
-    for fname in tests/*.py; do
-      echo >>"$fname" 'FFmpeg.__init__.__defaults__ = ("ffmpeg", *FFmpeg.__init__.__defaults__[1:])'
-    done
-  '';
+      #  The tests test a mock that does not behave like ffmpeg. If we default to the nix-store ffmpeg they fail.
+      for fname in tests/*.py; do
+        echo >>"$fname" 'FFmpeg.__init__.__defaults__ = ("ffmpeg", *FFmpeg.__init__.__defaults__[1:])'
+      done
+    ''
+    # uv-build in nixpkgs is now at 0.8.0, which otherwise breaks the constraint set by the package.
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'requires = ["uv_build>=0.7.9,<0.8.0"]' 'requires = ["uv_build>=0.7.9,<0.9.0"]'
+    '';
 
   pythonImportsCheck = [ "ffmpy" ];
 
