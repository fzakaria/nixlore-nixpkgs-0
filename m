From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlyre: add patch for xss via icon
Date: Wed, 04 Nov 2026 09:04:56 +0000
Message-ID: <583113.patch.975fc8d0880f@nixpkgs.nixlore.dev>
In-Reply-To: <583113@nixpkgs.nixlore.dev>
References: <583113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583113/commits/975fc8d0880f6fa0d8403b86c2125db8cbaa7b8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/TeXlyre/texlyre/security/advisories/GHSA-gg75-v533-34cq

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 3bf60a93602ad00e4ea31ba83c28b623f7680f5f)
---
 pkgs/by-name/te/texlyre/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
index c931b775ac4c..97eedf9915e4 100644
--- a/pkgs/by-name/te/texlyre/package.nix
+++ b/pkgs/by-name/te/texlyre/package.nix
@@ -2,7 +2,7 @@
   lib,
   xsel,
   serve,
-  fetchzip,
+  fetchpatch,
   stdenvNoCC,
   makeWrapper,
   buildNpmPackage,
@@ -22,6 +22,21 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-oYt+DG8lTAOY8MEZsJw2nkg7LGE/hEY7nw5UT9EQfZU=";
   };
 
+  patches = [
+    # fixes https://github.com/TeXlyre/texlyre/security/advisories/GHSA-gg75-v533-34cq
+    # remove on next release (> 0.13.0)
+    (fetchpatch {
+      name = "sanitize-icon.patch";
+      url = "https://github.com/TeXlyre/texlyre/commit/92b50ca050af8473f0fd51a048a7e1d60dcdb2dc.patch";
+      includes = [
+        "src/components/settings/ToolConfigCards.tsx"
+        "src/utils/toolConfigUtils.ts"
+        "tests/unit/utils/toolConfigUtils.test.ts"
+      ];
+      hash = "sha256-cgkHHL7zA4dJO+L0yRX6rpgf0MPlYUWijCDfG2vffVs=";
+    })
+  ];
+
   npmDepsHash = "sha256-MlxMej9huxgC73FUG8iifkxUnJHFWS9y50NaZ4C+aBE=";
 
   postPatch = ''
