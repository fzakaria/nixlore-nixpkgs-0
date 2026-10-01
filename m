From: "VERA LVX" <veralvx@veralvx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.piper-tts: fix monotonic_align install path
Date: Thu, 01 Oct 2026 10:55:39 +0000
Message-ID: <568982.patch.914a6cf8db7d@nixpkgs.nixlore.dev>
In-Reply-To: <568982@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982/commits/914a6cf8db7dcb727e1e2215eb4dcca066f96eab
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream imports the compiled extension as
piper.train.vits.monotonic_align.monotonic_align.core (see
build_monotonic_align.sh). Copying src/piper/train/vits into the
installed vits directory put it at piper/train/vits/vits/ instead,
next to a stray duplicate of the package, so training failed with
ModuleNotFoundError when the alignment step imported it.

Install just the extension where upstream expects it, and check the
import in the application whenever the train extra (and so torch)
is included.

Assisted-by: Claude (claude.ai), model Claude Opus 5.5
---
 pkgs/by-name/pi/piper-tts/package.nix                 | 5 +++++
 pkgs/development/python-modules/piper-tts/default.nix | 8 +++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 35f410c413cf..1b405fb9e2ff 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -17,5 +17,10 @@ python3Packages.toPythonApplication (
       ++ lib.optionals withHTTP oldAttrs.optional-dependencies.http
       ++ lib.optionals withJapanese oldAttrs.optional-dependencies.ja
       ++ lib.optionals withTrain oldAttrs.optional-dependencies.train;
+
+    pythonImportsCheck =
+      oldAttrs.pythonImportsCheck
+      # needs torch, so only checkable with the train extra
+      ++ lib.optionals withTrain [ "piper.train.vits.monotonic_align" ];
   })
 )
diff --git a/pkgs/development/python-modules/piper-tts/default.nix b/pkgs/development/python-modules/piper-tts/default.nix
index 89231c04af64..64c24807b2c7 100644
--- a/pkgs/development/python-modules/piper-tts/default.nix
+++ b/pkgs/development/python-modules/piper-tts/default.nix
@@ -134,9 +134,11 @@ buildPythonPackage (finalAttrs: {
 
   postInstall = ''
     ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python.sitePackages}/piper/
-    train=$out/${python.sitePackages}/piper/train/vits
-    rm -v src/piper/train/vits/monotonic_align/{Makefile,setup.py,core.c,core.pyx}
-    cp -Rv src/piper/train/vits $train/
+
+    # imported as piper.train.vits.monotonic_align.monotonic_align.core,
+    # see build_monotonic_align.sh
+    install -Dm755 -t $out/${python.sitePackages}/piper/train/vits/monotonic_align/monotonic_align \
+      src/piper/train/vits/monotonic_align/core.*.so
   '';
 
   nativeCheckInputs = [
