From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.looptime: disable failing time-based tests on all platforms
Date: Thu, 26 Nov 2026 22:39:35 +0000
Message-ID: <593891.patch.47ef79ec9ab6@nixpkgs.nixlore.dev>
In-Reply-To: <593891@nixpkgs.nixlore.dev>
References: <593891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593891/commits/47ef79ec9ab634fea8e1df7c7f836e086d609e5d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix https://hydra.nixos.org/build/355494258
---
 pkgs/development/python-modules/looptime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/looptime/default.nix b/pkgs/development/python-modules/looptime/default.nix
index 11b56f1b7229..e36eed323ab4 100644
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
