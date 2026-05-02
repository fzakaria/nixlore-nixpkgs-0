From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs-manual.epub: use structuredAttrs instead of passAsFile
Date: Sat, 02 May 2026 00:29:42 +0000
Message-ID: <515681.patch.33a31890647a@nixpkgs.nixlore.dev>
In-Reply-To: <515681@nixpkgs.nixlore.dev>
References: <515681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515681/commits/33a31890647a7fa1ef8bbed1fc8381a7665357b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/epub.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/epub.nix b/doc/doc-support/epub.nix
index 2b8d6b5f2470..a77c9d5dd6f8 100644
--- a/doc/doc-support/epub.nix
+++ b/doc/doc-support/epub.nix
@@ -37,16 +37,16 @@ runCommand "manual.epub"
       </book>
     '';
 
-    passAsFile = [ "epub" ];
+    __structuredAttrs = true;
   }
   ''
     mkdir scratch
-    xsltproc \
+    printf "%s" "$epub" | xsltproc \
       --param chapter.autolabel 0 \
       --nonet \
       --output scratch/ \
       ${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl \
-      $epubPath
+      -
 
     echo "application/epub+zip" > mimetype
     zip -0Xq -b "$TMPDIR" "$out" mimetype
