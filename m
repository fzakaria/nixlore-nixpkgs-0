From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.looptime: disable failing time-based tests on all platforms
Date: Thu, 03 Dec 2026 23:22:10 +0000
Message-ID: <597256.patch.16486e3573af@nixpkgs.nixlore.dev>
In-Reply-To: <597256@nixpkgs.nixlore.dev>
References: <597256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597256/commits/16486e3573afd45aee21c740c4d6ece55b15ea1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix https://hydra.nixos.org/build/355494258

(cherry picked from commit 47ef79ec9ab634fea8e1df7c7f836e086d609e5d)
---
 pkgs/development/python-modules/looptime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/looptime/default.nix b/pkgs/development/python-modules/looptime/default.nix
index 1a7a64dc3fa9..15b4fecc8e19 100644
--- a/pkgs/development/python-modules/looptime/default.nix
+++ b/pkgs/development/python-modules/looptime/default.nix
@@ -35,8 +35,8 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Time-based tests that fail pretty predictably on darwin but pass on linux
+  disabledTestPaths = [
+    # Time-based tests that fail pretty predictably on darwin, but often pass on linux
     "tests/test_chronometers.py::test_duration_resets_on_reuse"
     "tests/test_chronometers.py::test_conversion_to_float"
     "tests/test_chronometers.py::test_sync_context_manager"
