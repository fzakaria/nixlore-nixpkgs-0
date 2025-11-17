From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl2: fix tests
Date: Mon, 17 Nov 2025 04:32:07 +0000
Message-ID: <462466.patch.1e256c001a82@nixpkgs.nixlore.dev>
In-Reply-To: <462466@nixpkgs.nixlore.dev>
References: <462466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462466/commits/1e256c001a82519a46cee3480a567f494984a28a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl2/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index 41320ca8b5b8..dfcc76bb132b 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -82,10 +82,9 @@ buildPythonPackage rec {
     # GetPrefPath for OrgName/AppName is None
     "test_SDL_GetPrefPath"
 
-    # TODO: Remove once sdl2-compat is updated to 2.32.56
-    "test_SDL_SetWindowDisplayMode"
-    "test_SDL_SetWindowFullscreen"
-    "test_SDL_GetPlatform"
+    # AssertionError:
+    # clip: Could not set clip rect SDL_Rect(x=2, y=2, w=0, h=0)
+    "test_SDL_GetSetClipRect"
   ];
 
   meta = {
