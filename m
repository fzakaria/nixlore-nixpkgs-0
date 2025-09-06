From: "Eamon Caton" <git@etcaton.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ffmpeg-progress-yield: fix build on Darwin by disabling failing tests
Date: Sat, 06 Sep 2025 17:13:47 +0000
Message-ID: <440714.patch.339bd06f2dda@nixpkgs.nixlore.dev>
In-Reply-To: <440714@nixpkgs.nixlore.dev>
References: <440714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440714/commits/339bd06f2ddaffd13ffe9c61bb9006907dfae6af
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-progress-yield/default.nix  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 8470813caa61..167398c0c2cf 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -40,6 +41,16 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "test/test.py" ];
 
+  disabledTests = lib.optional stdenv.hostPlatform.isDarwin [
+    # cannot access /usr/bin/pgrep from the sandbox
+    "test_context_manager"
+    "test_context_manager_with_exception"
+    "test_automatic_cleanup_on_exception"
+    "test_async_context_manager"
+    "test_async_context_manager_with_exception"
+    "test_async_automatic_cleanup_on_exception"
+  ];
+
   pythonImportsCheck = [ "ffmpeg_progress_yield" ];
 
   meta = with lib; {
