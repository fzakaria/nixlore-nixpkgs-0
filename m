From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installAgentSkills: skip in fixed-output derivations
Date: Sat, 10 Oct 2026 01:16:37 +0000
Message-ID: <572305.patch.e07153e5aa93@nixpkgs.nixlore.dev>
In-Reply-To: <572305@nixpkgs.nixlore.dev>
References: <572305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572305/commits/e07153e5aa93b4dfe2bf70a03140c6779b132129
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed-output derivations like goModules can inherit this hook through
nativeBuildInputs. Installing skills there alter the output and break
its hash.
---
 .../in/installAgentSkills/setup-hook.sh       |  4 ++
 .../tests/fixed-output-derivation.nix         | 47 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/in/installAgentSkills/tests/fixed-output-derivation.nix

diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
index 1cb00a73f760..dbfd87d5c7ec 100644
--- a/pkgs/by-name/in/installAgentSkills/setup-hook.sh
+++ b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
@@ -69,6 +69,10 @@ installSkill() {
 installSkills() {
   if [ "${dontInstallAgentSkills-}" == 1 ]; then return; fi
 
+  # Fixed-output derivations like goModules can inherit this hook through nativeBuildInputs.
+  # Installing skills there would alter the output and break its hash.
+  if [ -n "${outputHash-}" ]; then return; fi
+
   (
     shopt -s globstar nullglob
     for skill in **/SKILL.md; do
diff --git a/pkgs/by-name/in/installAgentSkills/tests/fixed-output-derivation.nix b/pkgs/by-name/in/installAgentSkills/tests/fixed-output-derivation.nix
new file mode 100644
index 000000000000..ae6b60682b39
--- /dev/null
+++ b/pkgs/by-name/in/installAgentSkills/tests/fixed-output-derivation.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  testers,
+  installAgentSkills,
+}:
+
+# Fixed-output derivations like goModules can inherit this hook through nativeBuildInputs.
+# Installing skills there would alter the output and break its hash.
+# The salted name forces a rebuild whenever the hook changes.
+testers.invalidateFetcherByDrvHash stdenvNoCC.mkDerivation {
+  # no pname, like buildGoModule's goModules
+  name = "install-agent-skills--fixed-output-derivation";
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
+    mkdir -p test-skill/
+    touch test-skill/SKILL.md
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    echo ok > $out
+
+    runHook postInstall
+  '';
+
+  outputHashMode = "flat";
+  outputHashAlgo = "sha256";
+  outputHash = "sha256-3FG4yWwtdF3zvVWQ2ZAjCkgv0kcSNZlUjgYy/b+X/CI=";
+
+  meta.platforms = lib.platforms.all;
+}
