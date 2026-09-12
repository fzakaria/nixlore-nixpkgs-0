From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] installAgentSkills: add tests for hook
Date: Sat, 12 Sep 2026 04:55:41 +0000
Message-ID: <562469.patch.6120b13b5588@nixpkgs.nixlore.dev>
In-Reply-To: <562469@nixpkgs.nixlore.dev>
References: <562469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562469/commits/6120b13b55884deeb43b341731188cea4f423b8f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just good software engineering.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 64b034d72de3defe2431d12fceb370f0e27e1daa)
---
 .../by-name/in/installAgentSkills/package.nix | 16 +++++-
 .../tests/dont-install-skills.nix             | 50 +++++++++++++++++++
 .../tests/install-skill-skillBase.nix         | 29 +++++++++++
 .../tests/install-skill.nix                   | 26 ++++++++++
 .../tests/install-skills.nix                  | 47 +++++++++++++++++
 .../tests/symlink-install-skills.nix          | 31 ++++++++++++
 6 files changed, 198 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/dont-install-skills.nix
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/install-skill-skillBase.nix
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/install-skill.nix
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/install-skills.nix
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/symlink-install-skills.nix

diff --git a/pkgs/by-name/in/installAgentSkills/package.nix b/pkgs/by-name/in/installAgentSkills/package.nix
index a8802f3442d7..1956d32e0497 100644
--- a/pkgs/by-name/in/installAgentSkills/package.nix
+++ b/pkgs/by-name/in/installAgentSkills/package.nix
@@ -1,13 +1,27 @@
 {
   lib,
   callPackage,
-  makeSetupHook
+  makeSetupHook,
+  hunk,
+  worktrunk,
+  gh-stack,
 }:
 
 # used installFonts, installShellFiles as reference
 # See the header comment in ./setup-hook.sh for example usage.
 makeSetupHook {
   name = "install-agent-skills";
+  passthru = {
+    tests =
+      lib.packagesFromDirectoryRecursive {
+        inherit callPackage;
+        directory = ./tests;
+      }
+      // {
+        # few consumers that are good to test
+        inherit worktrunk hunk gh-stack;
+      };
+  };
   meta = {
     description = "Tools to install Agent skills into the correct directories";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/in/installAgentSkills/tests/dont-install-skills.nix b/pkgs/by-name/in/installAgentSkills/tests/dont-install-skills.nix
new file mode 100644
index 000000000000..f3c9908975a6
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/dont-install-skills.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenvNoCC,
+  installAgentSkills,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname is rquired for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for installAgentSkills
+  pname = "test";
+  name = "install-agent-skills--dont-install-skills";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ installAgentSkills ];
+
+  dontInstallAgentSkills = true;
+
+  # build phase happens before the hook is called to install the skills
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p test-skill/
+    touch test-skill/SKILL.md
+
+    runHook postBuild
+  '';
+
+  # if the skill file is created then the test should fail
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    if test -f $out/share/skills/$pname/test-skill/SKILL.md; then
+      exit 1
+    fi
+
+    touch $out
+
+    runHook postInstallCheck
+  '';
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/in/installAgentSkills/tests/install-skill-skillBase.nix b/pkgs/by-name/in/installAgentSkills/tests/install-skill-skillBase.nix
new file mode 100644
index 000000000000..d91fe640b3c1
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/install-skill-skillBase.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  installAgentSkills,
+  runCommandLocal,
+}:
+
+runCommandLocal "install-agent-skills--install-skill-skillBase"
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [ installAgentSkills ];
+    meta.platforms = lib.platforms.all;
+  }
+  ''
+    # required to functions/hook to work. this is a contrived example
+    # so its fine to manually set here
+    export pname=test-skillBase
+    export base=random-base
+
+    mkdir -p skill-xyz
+    echo "This is a test agent skill!" > skill-xyz/SKILL.md
+
+    installSkill ./skill-xyz $base
+    installSkill ./skill-xyz
+
+    cmp skill-xyz/SKILL.md $out/share/skills/$base/skill-xyz/SKILL.md
+    cmp $out/share/skills/$base/skill-xyz/SKILL.md $out/share/skills/$pname/skill-xyz/SKILL.md
+  ''
diff --git a/pkgs/by-name/in/installAgentSkills/tests/install-skill.nix b/pkgs/by-name/in/installAgentSkills/tests/install-skill.nix
new file mode 100644
index 000000000000..370a6923a103
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/install-skill.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  installAgentSkills,
+  runCommandLocal,
+}:
+
+runCommandLocal "install-agent-skills--install-skill"
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [ installAgentSkills ];
+    meta.platforms = lib.platforms.all;
+  }
+  ''
+    # required to functions/hook to work. this is a contrived example
+    # so its fine to manually set here
+    export pname=test-installSkill
+
+    mkdir -p skill-xyz
+    echo "This is a test agent skill!" > skill-xyz/SKILL.md
+
+    installSkill ./skill-xyz
+
+    cmp skill-xyz/SKILL.md $out/share/skills/$pname/skill-xyz/SKILL.md
+  ''
diff --git a/pkgs/by-name/in/installAgentSkills/tests/install-skills.nix b/pkgs/by-name/in/installAgentSkills/tests/install-skills.nix
new file mode 100644
index 000000000000..e6d0cf59ec15
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/install-skills.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  installAgentSkills,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname is rquired for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for installAgentSkills
+  pname = "test-installSkills";
+  name = "install-agent-skills--install-skills";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ installAgentSkills ];
+
+  # build phase happens before the hook is called to install the skills
+  buildPhase = ''
+    runHook preBuild
+
+    for skill in xyz abc nix; do
+      mkdir -p "skill-$skill"
+      echo "This is skill $skill" > "skill-$skill/SKILL.md"
+    done
+
+    runHook postBuild
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for skill in xyz abc nix; do
+      cmp "skill-$skill/SKILL.md" "$out/share/skills/$pname/skill-$skill/SKILL.md"
+    done
+
+    runHook postInstallCheck
+  '';
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/in/installAgentSkills/tests/symlink-install-skills.nix b/pkgs/by-name/in/installAgentSkills/tests/symlink-install-skills.nix
new file mode 100644
index 000000000000..8e389b2b5c8d
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/symlink-install-skills.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  installAgentSkills,
+  runCommandLocal,
+}:
+
+runCommandLocal "install-agent-skills--symlink-install-skill"
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [ installAgentSkills ];
+    meta.platforms = lib.platforms.all;
+  }
+  ''
+    # required to functions/hook to work. this is a contrived example
+    # so its fine to manually set here
+    export pname=test-installSkill
+
+    mkdir -p skill-xyz
+    echo "This is a test agent skill!" > skill-xyz/SKILL.md
+
+    ln -s skill-xyz skill-abc
+
+    installSkill ./skill-xyz
+    installSkill ./skill-abc
+
+    cmp skill-xyz/SKILL.md $out/share/skills/$pname/skill-xyz/SKILL.md
+    cmp $out/share/skills/$pname/skill-xyz/SKILL.md $out/share/skills/$pname/skill-abc/SKILL.md
+    if [ -L $out/share/skills/$pname/skill-abc ]; then exit 1; fi
+  ''
