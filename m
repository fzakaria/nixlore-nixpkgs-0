From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.ffmpeg-progress-yield: 1.0.2 -> 1.0.5
Date: Mon, 17 Nov 2025 22:19:51 +0000
Message-ID: <462716.patch.f75df2fe5fb1@nixpkgs.nixlore.dev>
In-Reply-To: <462716@nixpkgs.nixlore.dev>
References: <462716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462716/commits/f75df2fe5fb16fe34bffe7b7ca13407e6e60c6db
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/slhck/ffmpeg-progress-yield/blob/v1.0.5/CHANGELOG.md
---
 .../ffmpeg-progress-yield/default.nix               | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 167398c0c2cf..30c4ab473a9d 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -3,30 +3,27 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  uv-build,
   tqdm,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   ffmpeg,
   procps,
 }:
 
 buildPythonPackage rec {
   pname = "ffmpeg-progress-yield";
-  version = "1.0.2";
+  version = "1.0.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "slhck";
     repo = "ffmpeg-progress-yield";
     tag = "v${version}";
-    hash = "sha256-tX4CioyhZvHNe5PItNwCF68ZQhs4fpG1ZrloGtei07I=";
+    hash = "sha256-L3q0Tyh0e1qBV13NRlFxjS/39uKfJWVeN/AGXH+Jss8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
     tqdm
@@ -39,8 +36,6 @@ buildPythonPackage rec {
     procps
   ];
 
-  enabledTestPaths = [ "test/test.py" ];
-
   disabledTests = lib.optional stdenv.hostPlatform.isDarwin [
     # cannot access /usr/bin/pgrep from the sandbox
     "test_context_manager"
