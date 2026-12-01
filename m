From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] doc: fix substitute doc and recommend replaceVars
Date: Tue, 01 Dec 2026 00:00:16 +0000
Message-ID: <595864.patch.5491709453ff@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/5491709453ff471f95729f8973987e05f993b18e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/build-support.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index 40c0b20ed361..58b7af075187 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -26,12 +26,15 @@ is equivalent to:
 substitute {
   src = ./sourcefile.txt;
   substitutions = [
-    "--replace"
+    "--replace-fail"
     "@foo@"
     (lib.getExe foopkg)
   ];
 }
 ```
+
+If all substitutions are of the form `@varName@`, consider using [`replaceVars`](#pkgs-replacevars) instead, which has a more concise interface.
+
 :::
 
 ## `pkgs.replaceVars` {#pkgs-replacevars}
