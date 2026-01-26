From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.uqbar: migrate to finalAttrs
Date: Mon, 26 Jan 2026 00:24:55 +0000
Message-ID: <483815.patch.92490a34cf73@nixpkgs.nixlore.dev>
In-Reply-To: <483815@nixpkgs.nixlore.dev>
References: <483815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483815/commits/92490a34cf736e50b39d182bfb6407d027b110d4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uqbar/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index b1c14bc8756a..2185be8f8c3e 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -12,7 +12,7 @@
   unidecode,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "uqbar";
   version = "0.9.6";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "supriya-project";
     repo = "uqbar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1rK40lwZ3YmQZXhia2+iYRZxDCYvijXgBMIL5p7KmR0=";
   };
 
@@ -77,8 +77,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tools for creating Sphinx and Graphviz documentation";
     homepage = "https://github.com/supriya-project/uqbar";
-    changelog = "https://github.com/supriya-project/uqbar/releases/tag/v${version}";
+    changelog = "https://github.com/supriya-project/uqbar/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ davisrichard437 ];
   };
-}
+})
