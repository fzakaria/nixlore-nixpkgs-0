From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] doc/installAgentSkills: document consumer integration, fix typo
Date: Mon, 31 Aug 2026 02:13:37 +0000
Message-ID: <558216.patch.87a4588f09ae@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216/commits/87a4588f09aef573b38ef07d6591a286159f0444
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
