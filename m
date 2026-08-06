From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] setup-hooks/strip: fix double space in printed output
Date: Thu, 06 Aug 2026 12:54:19 +0000
Message-ID: <549867.patch.8c5838cc90ac@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/8c5838cc90ac30da3dce1fbdde6b021e7d48573f
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cosmetic change only

the loop above prefixes each path with a space, including the first one.

this "fix" looks odd in the echo, but beats using `${pathsNew:+ }` as a delimiter (which would be more correct, but also even more ugly)
---
 pkgs/build-support/setup-hooks/strip.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index f340ac49acd4..c0553c05ef99 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -71,7 +71,7 @@ stripDirs() {
     paths=${pathsNew}
 
     if [ -n "${paths}" ]; then
-        echo "stripping (with command $cmd and flags $stripFlags) in $paths"
+        echo "stripping (with command $cmd and flags $stripFlags) in$paths"
         local striperr
         striperr="$(mktemp --tmpdir="$TMPDIR" 'striperr.XXXXXX')"
         # Make sure we process files only once. `strip`ping the same file through different
