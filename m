From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] upsies: use finalAttrs
Date: Mon, 19 Jan 2026 11:57:06 +0000
Message-ID: <481613.patch.032a769278c2@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613/commits/032a769278c222d8d37108cd5e810e500fd1b563
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 5d9d0a001196..7deb4ca9ccd8 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -16,7 +16,7 @@ let
     oxipng
   ];
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "upsies";
   version = "2026.01.03";
   pyproject = true;
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     domain = "codeberg.org";
     owner = "plotski";
     repo = "upsies";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Ya1v0DR5a4fPsFVJKVSDbgy+hWE136aRV3pFMExlRhU=";
   };
 
@@ -122,4 +122,4 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "upsies";
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
