From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] doc/installAgentSkills: document consumer integration, fix typo
Date: Sat, 12 Sep 2026 04:16:29 +0000
Message-ID: <562465.patch.05cc9aa8ac4c@nixpkgs.nixlore.dev>
In-Reply-To: <562465@nixpkgs.nixlore.dev>
References: <562465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562465/commits/05cc9aa8ac4c7ab2bc744a74e432b0059b9bc036
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87a4588f09aef573b38ef07d6591a286159f0444)
---
 doc/hooks/installAgentSkills.section.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/installAgentSkills.section.md b/doc/hooks/installAgentSkills.section.md
index 30b27ca7f38d..c86b87a236e0 100644
--- a/doc/hooks/installAgentSkills.section.md
+++ b/doc/hooks/installAgentSkills.section.md
@@ -1,6 +1,8 @@
 # `installAgentSkills` {#installAgentSkills}
 
-This hook automatically installs LLM agent skills into the proper location in `$out/share/skills/($pname|$base)/$skill/`. Any consumers (codex, pi-coding-agent, etc.) should be configured to look for skills in this location.
+This hook automatically installs LLM agent skills into the proper location in `$out/share/skills/($pname|$base)/$skill/`.
+
+Agents do not scan package outputs themselves. Expose skills via `environment.pathsToLink = [ "/share/skills" ];` and symlink the wanted `share/skills/<pname>/<skill>` directories into the agent's skill directory (e.g. `~/.claude/skills/`).
 
 The automatic behavior of the hook can be disabled by setting the `dontInstallAgentSkills` variable to true.
 
@@ -38,7 +40,7 @@ Where `skills/skill-xyz` may look like:
 skills/skill-xyz:
   - SKILL.md
   - scripts/
-  - referneces/
+  - references/
   - assets/
   - ...
 ```
