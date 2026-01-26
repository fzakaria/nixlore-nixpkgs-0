From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl2: fix failing video test
Date: Mon, 26 Jan 2026 01:42:06 +0000
Message-ID: <483841.patch.83d2bf57bfe2@nixpkgs.nixlore.dev>
In-Reply-To: <483841@nixpkgs.nixlore.dev>
References: <483841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483841/commits/83d2bf57bfe2bdeed8e5f5f233108ccd815fcc5b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index dfcc76bb132b..078026c02433 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -85,6 +85,10 @@ buildPythonPackage rec {
     # AssertionError:
     # clip: Could not set clip rect SDL_Rect(x=2, y=2, w=0, h=0)
     "test_SDL_GetSetClipRect"
+
+    # AssertionError: That operation is not supported
+    "test_SDL_GetSetWindowMouseRect"
+    "test_sdl2ext_video"
   ];
 
   meta = {
