From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] installAgentSkills: init hook
Date: Sat, 12 Sep 2026 04:16:22 +0000
Message-ID: <562465.patch.f8d6d2af4ab7@nixpkgs.nixlore.dev>
In-Reply-To: <562465@nixpkgs.nixlore.dev>
References: <562465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562465/commits/f8d6d2af4ab73383a8dbc79f42801d73a79d96fa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're quickly seeing a bunch of competing standards to handle vendoring
programs' agent skills into Nixpkgs. We should standardize early and
handle this sanely before it becomes a mess.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 09a3941b6d6c30eca42cd8a31f00ed439807af16)
---
 .../by-name/in/installAgentSkills/package.nix | 15 ++++
 .../in/installAgentSkills/setup-hook.sh       | 79 +++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/in/installAgentSkills/package.nix
 create mode 100644 pkgs/by-name/in/installAgentSkills/setup-hook.sh

diff --git a/pkgs/by-name/in/installAgentSkills/package.nix b/pkgs/by-name/in/installAgentSkills/package.nix
new file mode 100644
index 000000000000..a8802f3442d7
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/package.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  callPackage,
+  makeSetupHook
+}:
+
+# used installFonts, installShellFiles as reference
+# See the header comment in ./setup-hook.sh for example usage.
+makeSetupHook {
+  name = "install-agent-skills";
+  meta = {
+    description = "Tools to install Agent skills into the correct directories";
+    license = lib.licenses.mit;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
new file mode 100644
index 000000000000..6d19a5fd240f
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
@@ -0,0 +1,79 @@
+# shellcheck shell=bash
+
+# Setup hook for the `installAgentSkills` package
+# Example usage in a derivation:
+#
+#   { ..., installAgentSkills, ... }:
+#   stdenv.mkDerivation {
+#     ...
+#     nativeBuildInputs = [ installAgentSkills ];
+#     ...
+#   }
+#
+# This hook also provides an `installSkill` function that can be used to install
+# skills manually into their respective folder
+#
+# Reference on skills standard here:
+#   https://github.com/agentskills/agentskills
+#
+#   An agent "skill" is structured:
+#     - SKILL.md - required: metadata + instructions
+#     - scripts/ - optional: executable code
+#     - references/ - optional: documentation
+#     - assets/ - optional: templates
+#     - ... - optional additional files/directories
+#
+
+preInstallHooks+=(installSkills)
+
+installSkill() {
+  if (($# != 1 && $# != 2)); then
+    nixErrorLog "expected 1 or 2 arguments!"
+    nixErrorLog "usage: installSkill skillDir [skillBase]"
+    nixErrorLog "where skillDir is \`dirname $1\` and skillBase is the skill parent directory"
+    nixErrorLog "unless set otherwise, skillBase=\$pname"
+    exit 1
+  fi
+
+  local skillName
+  skillName=$(basename -- "$1")
+  local skillBase="$2"
+
+  local base="${skillBase:-$pname}"
+
+  if [ -z "${pname}" ]; then
+    nixErrorLog "error: variable pname is unset"
+    exit 1
+  fi
+
+  if [ ! -d "$1" ]; then
+    nixErrorLog "expected ${skillName} to be a directory"
+    exit 1
+  fi
+
+  if [ ! -f "$1/SKILL.md" ]; then
+    nixErrorLog "error: ${skillName} doesn't contain a SKILL.md file"
+    exit 1
+  fi
+
+  local destdir="$out/share/skills/${base}"
+  local target="$destdir/$skillName"
+  if [ -e "$target" ]; then
+    nixErrorLog "error: $target already exists"
+    exit 1
+  fi
+
+  nixInfoLog "installing skill $1"
+  mkdir -p "$destdir"
+  cp -RLT -- "$1" "$target"
+}
+
+installSkills() {
+  if [ "${dontInstallAgentSkills-}" == 1 ]; then return; fi
+
+  # https://unix.stackexchange.com/questions/50692/executing-user-defined-function-in-a-find-exec-call
+  shopt -s globstar
+  for skill in **/SKILL.md; do
+    installSkill "$(dirname "$skill")"
+  done
+}
