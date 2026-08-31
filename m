From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] installAgentSkills: enable nullglob so packages without SKILL.md build
Date: Mon, 31 Aug 2026 02:13:36 +0000
Message-ID: <558216.patch.6d1c411f17c9@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216/commits/6d1c411f17c9266f13e883d9cd17588280e4ffdb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also scope shopt to a subshell and only require $pname when no
skillBase is given.
---
 .../in/installAgentSkills/setup-hook.sh       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
index 6d19a5fd240f..1cb00a73f760 100644
--- a/pkgs/by-name/in/installAgentSkills/setup-hook.sh
+++ b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
@@ -37,12 +37,10 @@ installSkill() {
 
   local skillName
   skillName=$(basename -- "$1")
-  local skillBase="$2"
+  local base="${2:-${pname-}}"
 
-  local base="${skillBase:-$pname}"
-
-  if [ -z "${pname}" ]; then
-    nixErrorLog "error: variable pname is unset"
+  if [ -z "$base" ]; then
+    nixErrorLog "error: no skillBase given and \$pname is unset"
     exit 1
   fi
 
@@ -71,9 +69,10 @@ installSkill() {
 installSkills() {
   if [ "${dontInstallAgentSkills-}" == 1 ]; then return; fi
 
-  # https://unix.stackexchange.com/questions/50692/executing-user-defined-function-in-a-find-exec-call
-  shopt -s globstar
-  for skill in **/SKILL.md; do
-    installSkill "$(dirname "$skill")"
-  done
+  (
+    shopt -s globstar nullglob
+    for skill in **/SKILL.md; do
+      installSkill "$(dirname -- "$skill")"
+    done
+  )
 }
