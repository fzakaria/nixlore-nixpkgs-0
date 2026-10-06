From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] mozc: drop legacy UT dictionary archive support
Date: Tue, 06 Oct 2026 05:08:57 +0000
Message-ID: <570751.patch.0e806c0e7de5@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/0e806c0e7de5c51db472c886403c3899c7155215
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All eight UT dictionary packages now provide plain .txt.bz2 files. Remove the transitional archive conversion and narrow the input glob.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/mo/mozc/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 79beca793989..0773e07ff675 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -217,21 +217,9 @@ stdenv.mkDerivation {
     runHook preBuild
   ''
   + lib.optionalString (dictionaries != [ ]) ''
-    # Accept both archive formats while the dictionaries are updated separately.
-    dictionaryInputs=()
-    for dictionary in ${lib.concatMapStringsSep " " (dictionary: "${dictionary}/mozcdic-ut-*.txt*.bz2") dictionaries}; do
-      case "$dictionary" in
-        *.tar.bz2)
-          dictionaryDir=$(mktemp -d)
-          tar -xjf "$dictionary" -C "$dictionaryDir"
-          bzip2 "$dictionaryDir"/*.txt
-          dictionaryInputs+=( "$dictionaryDir"/*.txt.bz2 )
-          ;;
-        *) dictionaryInputs+=( "$dictionary" ) ;;
-      esac
-    done
-
-    bzcat "''${dictionaryInputs[@]}" > mozcdic-ut.txt
+    bzcat ${
+      lib.concatMapStringsSep " " (dictionary: "${dictionary}/mozcdic-ut-*.txt.bz2") dictionaries
+    } > mozcdic-ut.txt
     # Present the title dump in upstream's offset:page_id:title format.
     gzip -dc ${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz \
       | sed '1d; s/_/ /g; s/^/0:0:/' > jawiki-all-titles-in-ns0
