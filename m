From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python313Packages.pysdl2: skip failing test_SDL_GetSetWindowMouseRect
Date: Mon, 15 Sep 2025 03:53:27 +0000
Message-ID: <443053.patch.f8ebd89b6d40@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/f8ebd89b6d403e9d6f220b0cfc411e54943e6b40
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index dfcc76bb132b..66fb3a4664aa 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -85,6 +85,9 @@ buildPythonPackage rec {
     # AssertionError:
     # clip: Could not set clip rect SDL_Rect(x=2, y=2, w=0, h=0)
     "test_SDL_GetSetClipRect"
+
+    # AssertionError: That operation is not supported
+    "test_SDL_GetSetWindowMouseRect"
   ];
 
   meta = {
