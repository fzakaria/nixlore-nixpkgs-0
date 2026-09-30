From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] maintainers/scripts/get-maintainer: allow querying for affiliation
Date: Wed, 30 Sep 2026 16:57:12 +0000
Message-ID: <568731.patch.5e4cb4f51268@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731/commits/5e4cb4f5126857cfc44e435edb93eb30ff7c78e0
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/get-maintainer.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
index ae21641b4fc5..2733c27246ec 100755
--- a/maintainers/scripts/get-maintainer.sh
+++ b/maintainers/scripts/get-maintainer.sh
@@ -7,7 +7,7 @@
 
 set -euo pipefail
 
-declare -A SELECTORS=( [handle]= [email]= [github]= [githubId]= [matrix]= [name]= )
+declare -A SELECTORS=( [handle]= [email]= [github]= [githubId]= [matrix]= [name]= [affiliation]= )
 HELP_MESSAGE="usage: '$0' [selector] value
 examples:
   get-maintainer.sh nicoo
@@ -62,6 +62,9 @@ query() {
     githubId)
       select="select(.${selector} == $value)"
       ;;
+    affiliation)
+      select="select(.${selector} | has(\"$value\"))"
+      ;;
     *)
       select="select(.${selector} == \"$value\")"
   esac
