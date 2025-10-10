From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: fix ls-R reproducibility by sorting file listings
Date: Fri, 10 Oct 2025 23:15:10 +0000
Message-ID: <450834.patch.458eb88de84c@nixpkgs.nixlore.dev>
In-Reply-To: <450834@nixpkgs.nixlore.dev>
References: <450834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450834/commits/458eb88de84ce35732af92ceba416f7bcb2a3340
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add --sort flag to all mktexlsr invocations to ensure deterministic
ordering of files and directories in the generated ls-R database files.

This fixes the non-reproducible builds reported in issue #450461 where
the ordering of entries in /share/texmf-var/ls-R varied between builds.

The --sort option is available in mktexlsr.pl and ensures that directory
and file entries are sorted alphabetically before being written, making
builds bit-by-bit reproducible.

Fixes: #450461
---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 2 +-
 pkgs/tools/typesetting/tex/texlive/build-tex-env.sh  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index d179ef835a92..ae919c2a3fd4 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -224,7 +224,7 @@ lib.fix (
 
       postBuild = # generate ls-R database
         ''
-          mktexlsr "$out"
+          mktexlsr --sort "$out"
         '';
     };
 
diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh b/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh
index baa508047f84..27ef248202ba 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh
@@ -153,7 +153,7 @@ installtl_do_postinst_stuff () {
 
     # make new files available
     tlutils_info "running mktexlsr $TEXMFSYSVAR $TEXMFSYSCONFIG"
-    mktexlsr "$TEXMFSYSVAR" "$TEXMFSYSCONFIG"
+    mktexlsr --sort "$TEXMFSYSVAR" "$TEXMFSYSCONFIG"
 
     # can be skipped if generating formats only
     if [[ -z $__formatsOf ]] ; then
@@ -164,7 +164,7 @@ installtl_do_postinst_stuff () {
         # tlmgr --no-execute-actions paper letter
         # install-tl: "rerun mktexlsr for updmap-sys and tlmgr paper updates"
         tlutils_info "re-running mktexlsr $TEXMFSYSVAR $TEXMFSYSCONFIG"
-        mktexlsr "$TEXMFSYSVAR" "$TEXMFSYSCONFIG"
+        mktexlsr --sort "$TEXMFSYSVAR" "$TEXMFSYSCONFIG"
 
         tlutils_update_context_cache
     fi
