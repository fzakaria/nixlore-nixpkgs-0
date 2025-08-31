From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ffmpeg-progress-yield: fix build
Date: Sun, 31 Aug 2025 14:10:20 +0000
Message-ID: <438922.patch.4413d1df7150@nixpkgs.nixlore.dev>
In-Reply-To: <438922@nixpkgs.nixlore.dev>
References: <438922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438922/commits/4413d1df715054357cccbf73d9a0bda34e5580ac
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-progress-yield/default.nix       | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 626a3ff82d99..aaa8e5d534a0 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   tqdm,
+  pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
   ffmpeg,
@@ -31,16 +32,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
     ffmpeg
     procps
   ];
 
-  disabledTests = [
-    "test_quit"
-    "test_quit_gracefully"
-  ];
-
   enabledTestPaths = [ "test/test.py" ];
 
   pythonImportsCheck = [ "ffmpeg_progress_yield" ];
