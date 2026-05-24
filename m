From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/85] rebase-nixpkgs: add NixOS test step
Date: Sun, 24 May 2026 16:41:01 +0000
Message-ID: <523674.patch.fbd39c2bf02d@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/fbd39c2bf02ddefb262b30f032eb051790d378ee
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .claude/skills/rebase-nixpkgs/SKILL.md | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/.claude/skills/rebase-nixpkgs/SKILL.md b/.claude/skills/rebase-nixpkgs/SKILL.md
index 7be333b1e4a8..f5a049200754 100644
--- a/.claude/skills/rebase-nixpkgs/SKILL.md
+++ b/.claude/skills/rebase-nixpkgs/SKILL.md
@@ -247,7 +247,24 @@ Common failure modes and how to handle them:
 
 Do not "fix" a build by deleting our patch or reverting our commit — that defeats the purpose of the fork. If a patch is genuinely obsolete (upstream merged it), confirm by reading upstream, then remove the patch and note it in the commit message.
 
-## 6. Report
+## 6. Run NixOS tests
+
+After all packages build, run the NixOS integration tests for packages that have them. Check `nixos/tests/all-tests.nix` for test attributes that match the package names from `xzar.sh`.
+
+For each matching test, run it:
+
+```bash
+NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A nixosTests.<test-name> --out-link /tmp/result-test-<test-name>
+```
+
+Known tests to look for (re-derive from `all-tests.nix` each run):
+- `openclaw` — tests openclaw gateway + ollama with a pre-fetched qwen3 model
+- `ollama` — tests ollama service
+- `ollama-cuda`, `ollama-rocm`, `ollama-vulkan` — GPU-variant tests (Linux only)
+
+If a test fails, investigate and fix the issue (module config, missing dependency, test script bug, etc.) before proceeding. Every test must pass.
+
+## 7. Report
 
 When all packages build, summarise to the user:
 - which conflicts you resolved and how (one line each),
@@ -255,6 +272,7 @@ When all packages build, summarise to the user:
 - which packages were skipped for version updates and why (e.g. fork pin, already latest, update broke build),
 - which patches you had to rebase,
 - any package whose fix was non-trivial,
-- for each updated package: the worktree path (`/tmp/wt-<pkg-name>`), the branch name (`<pkg-name>-<version>`), and the remote it was pushed to (`git@github.com:mkg20001/nixpkgs`).
+- for each updated package: the worktree path (`/tmp/wt-<pkg-name>`), the branch name (`<pkg-name>-<version>`), and the remote it was pushed to (`git@github.com:mkg20001/nixpkgs`),
+- which NixOS tests were run and their pass/fail status.
 
 Then stop. Pushing and running `xzar.sh` for real is the user's call.
