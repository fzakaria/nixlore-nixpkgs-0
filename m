From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.youtubeaio: 2.0.0 -> 2.1.0
Date: Sat, 15 Nov 2025 03:19:20 +0000
Message-ID: <461801.patch.661af4d58ca9@nixpkgs.nixlore.dev>
In-Reply-To: <461801@nixpkgs.nixlore.dev>
References: <461801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461801/commits/661af4d58ca9a3e037c4d467c729ad838a3ed9c1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-youtube/compare/v2.0.0...v2.1.0

Changelog: https://github.com/joostlek/python-youtube/releases/tag/v2.1.0
---
 .../python-modules/youtubeaio/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/youtubeaio/default.nix b/pkgs/development/python-modules/youtubeaio/default.nix
index 3641d821b9f6..7636c888189e 100644
--- a/pkgs/development/python-modules/youtubeaio/default.nix
+++ b/pkgs/development/python-modules/youtubeaio/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   poetry-core,
   aiohttp,
@@ -16,18 +15,21 @@
 
 buildPythonPackage rec {
   pname = "youtubeaio";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-youtube";
     tag = "v${version}";
-    hash = "sha256-lpmqQXizfFJXgGcKWhFqS4XMML12CFlB40k2ixdszCM=";
+    hash = "sha256-qN2HV30Ds/FUOUG84cbtOgu2wVGeBRbwfYeXiP554g8=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/__snapshots__/test_video.ambr \
+      --replace-fail "TzInfo(0)" "TzInfo(UTC)"
+  '';
+
   build-system = [ poetry-core ];
 
   dependencies = [
