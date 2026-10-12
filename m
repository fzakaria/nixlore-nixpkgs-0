From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cairosvg: update to finalAttrs, __structuredAttrs
Date: Mon, 12 Oct 2026 17:17:01 +0000
Message-ID: <573284.patch.8f76d8320bc9@nixpkgs.nixlore.dev>
In-Reply-To: <573284@nixpkgs.nixlore.dev>
References: <573284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573284/commits/8f76d8320bc9d795fbe8b34683e73302dc06e135
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cairosvg/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index 7daab37c42a4..130dec3388f5 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -17,15 +17,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cairosvg";
   version = "2.9.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "CairoSVG";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-WtMFOYaN/cRrL1Q4ma/UkR3kNFObNhp0Gm7i9NQAqz8=";
   };
 
@@ -49,10 +50,10 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://cairosvg.org";
-    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${version}";
+    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Plus;
     description = "SVG converter based on Cairo";
     mainProgram = "cairosvg";
     maintainers = [ lib.maintainers.sarahec ];
   };
-}
+})
