From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/scripts/update.py: fix exclusion of commitBody when commitMessage is provided
Date: Sun, 12 Jul 2026 21:03:25 +0000
Message-ID: <541198.patch.cce826bedac1@nixpkgs.nixlore.dev>
In-Reply-To: <541198@nixpkgs.nixlore.dev>
References: <541198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541198/commits/cce826bedac124fc5de6666e1c49375f6632aad9
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When manually providing a commit message, the logic to add
a commit body is skipped accidentally.
---
 maintainers/scripts/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index ca35f04d1285..bf52c01bb56f 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -307,7 +307,7 @@ async def commit_changes(
             commit_message = "{attrPath}: {oldVersion} -> {newVersion}".format(**change)
             if "commitMessage" in change:
                 commit_message = change["commitMessage"]
-            elif "commitBody" in change:
+            if "commitBody" in change:
                 commit_message = commit_message + "\n\n" + change["commitBody"]
             await check_subprocess_output(
                 "git",
