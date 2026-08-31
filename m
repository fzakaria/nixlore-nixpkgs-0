From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] doc/installAgentSkills: init hook docs in manual
Date: Mon, 31 Aug 2026 02:13:30 +0000
Message-ID: <558216.patch.c9c96ac4ff8c@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216/commits/c9c96ac4ff8cdcf7229665aaceae0702f3792f02
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 doc/hooks/installAgentSkills.section.md | 45 +++++++++++++++++++++++++
 doc/nav.json                            |  3 ++
 doc/redirects.json                      |  9 +++++
 3 files changed, 57 insertions(+)
 create mode 100644 doc/hooks/installAgentSkills.section.md

diff --git a/doc/hooks/installAgentSkills.section.md b/doc/hooks/installAgentSkills.section.md
new file mode 100644
index 000000000000..30b27ca7f38d
--- /dev/null
+++ b/doc/hooks/installAgentSkills.section.md
@@ -0,0 +1,45 @@
+# `installAgentSkills` {#installAgentSkills}
+
+This hook automatically installs LLM agent skills into the proper location in `$out/share/skills/($pname|$base)/$skill/`. Any consumers (codex, pi-coding-agent, etc.) should be configured to look for skills in this location.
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
+  - referneces/
+  - assets/
+  - ...
+```
+
diff --git a/doc/nav.json b/doc/nav.json
index 6ad379a6f9e0..3890f72e7ec2 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -247,6 +247,9 @@
             {
               "file": "hooks/haredo.section.md"
             },
+            {
+              "file": "hooks/installAgentSkills.section.md"
+            },
             {
               "file": "hooks/installShellFiles.section.md"
             },
diff --git a/doc/redirects.json b/doc/redirects.json
index a36ac7fdf522..69334558c152 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -167,6 +167,15 @@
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
