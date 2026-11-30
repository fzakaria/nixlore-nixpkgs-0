From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/javascript: fix jq example for overriding package.json
Date: Mon, 30 Nov 2026 01:55:52 +0000
Message-ID: <595325.patch.43dc1942a462@nixpkgs.nixlore.dev>
In-Reply-To: <595325@nixpkgs.nixlore.dev>
References: <595325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595325/commits/43dc1942a462896f9ab25b22c696156a8260c6b6
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close the unterminated filter quote.
---
 doc/languages-frameworks/javascript.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 4a55f3e00981..c3e79ce7e146 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -63,8 +63,7 @@ Exceptions to this rule are:
   {
     patchedPackageJSON = final.runCommand "package.json" { } ''
       ${lib.getExe jq} '.version = "0.4.0" |
-        .devDependencies."@jsdoc/cli" = "^0.2.5"
-        ${sonar-src}/package.json > $out
+        .devDependencies."@jsdoc/cli" = "^0.2.5"' ${sonar-src}/package.json > $out
     '';
   }
   ```
