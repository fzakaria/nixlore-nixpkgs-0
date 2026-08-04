From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] stestrCheckHook: support __structuredAttrs in disabledTestsRegex
Date: Tue, 04 Aug 2026 21:31:34 +0000
Message-ID: <549305.patch.522210ad7589@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/522210ad7589dbe5d01b59e36c3a5ef10da04015
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle disabledTestsRegex with concatTo,
as it is a Bash array under __structuredAttrs
and `read -ra` only picked up its first element.
---
 pkgs/development/interpreters/python/hooks/stestr-check-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
index e5a07f2b48ae..06ecd734ced5 100644
--- a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
@@ -10,7 +10,7 @@ function stestrCheckPhase() {
     local -a patterns=()
 
     # Append regex pattern
-    read -ra patterns <<< "$disabledTestsRegex"
+    concatTo patterns disabledTestsRegex
 
     # Sanitize disabledTests options
     if [[ -n "${disabledTests[*]-}" ]] || [[ -n "${disabledTestsRegex[*]-}" ]]; then
