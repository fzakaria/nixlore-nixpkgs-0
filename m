From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlyre: 0.13.0 -> 0.14.0
Date: Thu, 05 Nov 2026 11:49:16 +0000
Message-ID: <583587.patch.cca75ab7796e@nixpkgs.nixlore.dev>
In-Reply-To: <583587@nixpkgs.nixlore.dev>
References: <583587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583587/commits/cca75ab7796e1d5adf37ac1e5f2fd36bccd2c06b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TeXlyre/texlyre/compare/v0.13.0...v0.14.0
Changelog: https://github.com/TeXlyre/texlyre/releases/tag/v0.14.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 17913f81717d807861046399f6ac4bfd8fab2de2)
---
 pkgs/by-name/te/texlyre/package.nix | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
index 97eedf9915e4..d48501cbde12 100644
--- a/pkgs/by-name/te/texlyre/package.nix
+++ b/pkgs/by-name/te/texlyre/package.nix
@@ -13,31 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "texlyre";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "TeXlyre";
     repo = "texlyre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oYt+DG8lTAOY8MEZsJw2nkg7LGE/hEY7nw5UT9EQfZU=";
+    hash = "sha256-XcrdxinWdC4FL+4Dxx6yZR7Ahsdhb2tkdEzO6KSt12M=";
   };
 
-  patches = [
-    # fixes https://github.com/TeXlyre/texlyre/security/advisories/GHSA-gg75-v533-34cq
-    # remove on next release (> 0.13.0)
-    (fetchpatch {
-      name = "sanitize-icon.patch";
-      url = "https://github.com/TeXlyre/texlyre/commit/92b50ca050af8473f0fd51a048a7e1d60dcdb2dc.patch";
-      includes = [
-        "src/components/settings/ToolConfigCards.tsx"
-        "src/utils/toolConfigUtils.ts"
-        "tests/unit/utils/toolConfigUtils.test.ts"
-      ];
-      hash = "sha256-cgkHHL7zA4dJO+L0yRX6rpgf0MPlYUWijCDfG2vffVs=";
-    })
-  ];
-
-  npmDepsHash = "sha256-MlxMej9huxgC73FUG8iifkxUnJHFWS9y50NaZ4C+aBE=";
+  npmDepsHash = "sha256-EaSimh+e8/yfh3UzjEUDKFn51D8oA91oz+62sDfEmCY=";
 
   postPatch = ''
     sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
@@ -98,12 +83,12 @@ buildNpmPackage (finalAttrs: {
     });
     busytexAssets = stdenvNoCC.mkDerivation (finalAttrs: {
       pname = "busytex-assets";
-      version = "1.4.0";
+      version = "1.4.1";
       src = fetchFromGitHub {
         owner = "TeXlyre";
         repo = "texlyre-busytex";
         tag = "assets-v${finalAttrs.version}";
-        hash = "sha256-TRpfACtq11t1tJ9waavroujgnPLHyNp3i+F4DBYCwuY=";
+        hash = "sha256-exeJEx9Mzf0ivkNM7fwwINfjAhk5dXpvZy3m1j12s8E=";
       };
       dontBuild = true;
       installPhase = "cp -a . $out";
