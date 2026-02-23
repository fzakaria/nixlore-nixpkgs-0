From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-packages-bulk-updater: init at 0.1.0
Date: Mon, 23 Feb 2026 16:06:52 +0000
Message-ID: <493379.patch.02c48cf28117@nixpkgs.nixlore.dev>
In-Reply-To: <493379@nixpkgs.nixlore.dev>
References: <493379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493379/commits/02c48cf28117f72006091f7de0a3ecd1227f0fa9
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cosmic-packages-bulk-updater/package.nix  | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix

diff --git a/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix b/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix
new file mode 100644
index 000000000000..499c1dbeac88
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix
@@ -0,0 +1,67 @@
+{
+  pkgs, # required to get a list of all actionable packages
+  lib,
+  stdenvNoCC,
+  writeShellScript,
+  git,
+}:
+
+let
+  hasMetaAttr = pkg: pkg ? meta;
+  hasMetaTeamsAttr = pkg: if hasMetaAttr pkg then pkg.meta ? teams else false;
+  isMaintainedByCosmicTeam =
+    pkg: if hasMetaTeamsAttr pkg then builtins.elem lib.teams.cosmic pkg.meta.teams else false;
+  getPkgPname = pkg: if pkg ? pname then pkg.pname else null;
+  ignoredMaintainedPkgs =
+    pkg:
+    !(builtins.elem (getPkgPname pkg) [
+      "cosmic-design-demo"
+      "cosmic-packages-bulk-updater"
+      null
+    ]);
+  allPkgs = lib.attrsets.attrValues pkgs;
+  cosmicPkgs = builtins.filter (
+    pkg:
+    let
+      result = builtins.tryEval (isMaintainedByCosmicTeam pkg && ignoredMaintainedPkgs pkg);
+    in
+    result.success && result.value
+  ) allPkgs;
+  cosmicPackagesList = builtins.map (pkg: getPkgPname pkg) cosmicPkgs;
+in
+
+stdenvNoCC.mkDerivation {
+  pname = "cosmic-packages-bulk-updater";
+  version = "0.1.0";
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir $out
+    echo '${lib.strings.concatStringsSep "\n" cosmicPackagesList}' > $out/pkgs-to-be-auto-upgraded
+  '';
+
+  passthru.updateScript = writeShellScript "update-cosmic-packages" ''
+    set -xeuf -o pipefail
+
+    pushd "$(${git}/bin/git rev-parse --show-toplevel)" || exit 1
+    exec nix-shell maintainers/scripts/update.nix \
+        --argstr commit true \
+        --argstr keep-going true \
+        --argstr max-workers 1 \
+        --argstr skip-prompt true \
+        --arg predicate '(path: pkg: builtins.elem (pkg.pname or "") ["${lib.strings.concatStringsSep "\" \" " cosmicPackagesList}"])'
+  '';
+
+  meta = {
+    description = ''
+      A package to auto-upgrade all COSMIC packages maintained by the nixpkgs COSMIC team.
+      **PLEASE DO NOT INSTALL THIS**
+    '';
+    license = lib.licenses.mit;
+    teams = [ lib.teams.cosmic ];
+    platforms = lib.platforms.linux;
+    hydraPlatforms = [ ]; # no need to build this in Hydra
+  };
+}
