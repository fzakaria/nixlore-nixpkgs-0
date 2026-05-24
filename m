From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/85] rebase-nixpkgs: add disk-space cleanup step
Date: Sun, 24 May 2026 16:41:35 +0000
Message-ID: <523674.patch.3dc5b5139312@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/3dc5b5139312424de46291bf046db2093c38f8cf
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .claude/skills/rebase-nixpkgs/SKILL.md | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/.claude/skills/rebase-nixpkgs/SKILL.md b/.claude/skills/rebase-nixpkgs/SKILL.md
index 90772de95341..d969e3e348d3 100644
--- a/.claude/skills/rebase-nixpkgs/SKILL.md
+++ b/.claude/skills/rebase-nixpkgs/SKILL.md
@@ -219,6 +219,20 @@ Read `xzar.sh` and extract the list of attribute names passed to `nix-build -A`.
 
 (Re-derive the list from the script each run — don't hardcode it; the user updates `xzar.sh`.)
 
+### Free disk space before building
+
+Big builds (`cudatoolkit`, `lmstudio`, `unsloth`, `ollama-cuda`, `ollama-rocm`) can easily exceed 30 GiB combined. Before kicking off the build phase, check disk space and prune old store paths if needed:
+
+```bash
+df -h /
+# If free space is tight (< ~25 GiB), free it:
+nix-collect-garbage --delete-old
+```
+
+`--delete-old` removes prior profile generations and any store paths no longer referenced by a gcroot. It does **not** touch derivations kept alive by current `/tmp/result-*` symlinks, so in-progress build results are safe. Expect to recover 10–30 GiB on a stale tree.
+
+Run this at the start of step 5, and again between builds if you see "No space left on device" or `df` drops below ~5 GiB.
+
 For each attribute, build with `--out-link` and then verify the binary runs:
 
 ```bash
