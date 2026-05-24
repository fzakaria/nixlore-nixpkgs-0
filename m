From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/85] docs: add PLANAI.md with repo setup and rebase workflow
Date: Sun, 24 May 2026 16:40:28 +0000
Message-ID: <523674.patch.719cf940f984@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/719cf940f98454c4fbc3b4a4edb867a9394c1f5f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 PLANAI.md | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 PLANAI.md

diff --git a/PLANAI.md b/PLANAI.md
new file mode 100644
index 000000000000..1d8db0391449
--- /dev/null
+++ b/PLANAI.md
@@ -0,0 +1,41 @@
+# Plan AI nixpkgs setup
+
+## Clone & configure remotes
+
+```bash
+# Clone upstream nixpkgs as origin
+git clone git@github.com:NixOS/nixpkgs.git
+cd nixpkgs
+
+# Add plan-ai remote
+git remote add planai git@git.plan.ai:plan-ai/nixpkgs
+
+# Fetch everything
+git fetch --all
+```
+
+## Switch to the plan-ai branch
+
+```bash
+git checkout -b plan-ai planai/plan-ai
+```
+
+## Rebase onto upstream master
+
+```bash
+# Fetch latest upstream
+git fetch origin
+
+# Rebase plan-ai on top of origin/master
+git rebase origin/master
+```
+
+Resolve any conflicts as they come up, then `git rebase --continue`.
+
+## Force push the rebased branch
+
+```bash
+git push planai plan-ai --force-with-lease
+```
+
+Use `--force-with-lease` instead of `--force` to avoid overwriting changes pushed by someone else since your last fetch.
