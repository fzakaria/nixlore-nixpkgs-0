From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/installAgentSkills: init hook docs in manual
Date: Sat, 12 Sep 2026 04:55:42 +0000
Message-ID: <562469.patch.f69cf1356753@nixpkgs.nixlore.dev>
In-Reply-To: <562469@nixpkgs.nixlore.dev>
References: <562469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562469/commits/f69cf135675306c561d90fb46f856c15a42391bf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit c9c96ac4ff8cdcf7229665aaceae0702f3792f02)
(cherry picked from commit 87a4588f09aef573b38ef07d6591a286159f0444)
---
 doc/hooks/installAgentSkills.section.md | 47 +++++++++++++++++++++++++
 doc/redirects.json                      |  9 +++++
 2 files changed, 56 insertions(+)
 create mode 100644 doc/hooks/installAgentSkills.section.md

diff --git a/doc/hooks/installAgentSkills.section.md b/doc/hooks/installAgentSkills.section.md
new file mode 100644
index 000000000000..c86b87a236e0
--- /dev/null
+++ b/doc/hooks/installAgentSkills.section.md
@@ -0,0 +1,47 @@
+# `installAgentSkills` {#installAgentSkills}
+
+This hook automatically installs LLM agent skills into the proper location in `$out/share/skills/($pname|$base)/$skill/`.
+
+Agents do not scan package outputs themselves. Expose skills via `environment.pathsToLink = [ "/share/skills" ];` and symlink the wanted `share/skills/<pname>/<skill>` directories into the agent's skill directory (e.g. `~/.claude/skills/`).
+
+The automatic behavior of the hook can be disabled by setting the `dontInstallAgentSkills` variable to true.
+
+Additionally, it exposes the `installSkill` function that can be used from `postInstall`
+
+## `installSkill` {#installAgentSkills-installSkill}
+
+The `installSkill` function takes one or two arguments: a directory to copy to the install location, and an optional base directory.
+
+NB: passing a SKILL.md file directly as the first argument will fail as skills often contain other examples and tooling within the same directory.
+
+### Example Usage {#installAgentSkills-installSkill-exampleusage}
+
+```nix
+{
+  nativeBuildInputs = [ installAgentSkills ];
+
+  postInstall = ''
+    installSkill skills/skill-xyz
+  '';
+  # installs to $out/share/skills/$pname/skill-xyz
+
+  # OR
+
+  postInstall = ''
+    installSkill skills/skill-xyz random-base
+  '';
+  # installs to $out/share/skills/random-base/skill-xyz
+}
+```
+
+Where `skills/skill-xyz` may look like:
+
+```
+skills/skill-xyz:
+  - SKILL.md
+  - scripts/
+  - references/
+  - assets/
+  - ...
+```
+
diff --git a/doc/redirects.json b/doc/redirects.json
index edc4696b1821..e6cba9298107 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -137,6 +137,15 @@
   "inkscape-plugins": [
     "index.html#inkscape-plugins"
   ],
+  "installAgentSkills": [
+    "index.html#installAgentSkills"
+  ],
+  "installAgentSkills-installSkill": [
+    "index.html#installAgentSkills-installSkill"
+  ],
+  "installAgentSkills-installSkill-exampleusage": [
+    "index.html#installAgentSkills-installSkill-exampleusage"
+  ],
   "installfonts": [
     "index.html#installfonts"
   ],
