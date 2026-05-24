From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/85] rebase-nixpkgs: add auto-update step and use gh CLI
Date: Sun, 24 May 2026 16:40:56 +0000
Message-ID: <523674.patch.1ec71fc97def@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/1ec71fc97def28cf1e61759f38f126be1230193d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add step 4 to check and update packages to latest upstream versions
before building. Switch GitHub API calls from curl to gh CLI.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .claude/skills/rebase-nixpkgs/SKILL.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.claude/skills/rebase-nixpkgs/SKILL.md b/.claude/skills/rebase-nixpkgs/SKILL.md
index 89de4110e5b5..a9ee95cdc005 100644
--- a/.claude/skills/rebase-nixpkgs/SKILL.md
+++ b/.claude/skills/rebase-nixpkgs/SKILL.md
@@ -63,16 +63,16 @@ Read the package's nix expression and find its `fetchFromGitHub` (or equivalent)
 
 ### 4.2 Find the latest release version
 
-Use the GitHub API to find the latest release tag:
+Use the `gh` CLI to find the latest release tag:
 
 ```bash
-curl -sL "https://api.github.com/repos/<owner>/<repo>/releases/latest" | jq -r '.tag_name'
+gh release view --repo <owner>/<repo> --json tagName -q '.tagName'
 ```
 
-If the repo doesn't use GitHub Releases (the above returns `null`), fall back to the latest tag:
+If the repo doesn't use GitHub Releases (the above errors), fall back to the latest tag:
 
 ```bash
-curl -sL "https://api.github.com/repos/<owner>/<repo>/tags?per_page=1" | jq -r '.[0].name'
+gh api repos/<owner>/<repo>/tags --jq '.[0].name'
 ```
 
 Strip the leading `v` prefix if the nix expression's `version` field doesn't include one (most don't).
