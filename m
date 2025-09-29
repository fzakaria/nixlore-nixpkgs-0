From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cockpit-files: init at 34
Date: Mon, 29 Sep 2025 01:43:58 +0000
Message-ID: <447043.patch.ace29d0cfa8e@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043/commits/ace29d0cfa8edcd78879af6a208928858c51a885
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/co/cockpit-files/package.nix | 56 +++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/co/cockpit-files/package.nix

diff --git a/pkgs/by-name/co/cockpit-files/package.nix b/pkgs/by-name/co/cockpit-files/package.nix
new file mode 100644
index 000000000000..5b1ac0e97489
--- /dev/null
+++ b/pkgs/by-name/co/cockpit-files/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  cockpit,
+  nodejs,
+  gettext,
+  writeShellScriptBin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cockpit-files";
+  version = "34";
+
+  src = fetchFromGitHub {
+    owner = "cockpit-project";
+    repo = "cockpit-files";
+    tag = finalAttrs.version;
+    hash = "sha256-nxlPzNrX3mAwhR8mpRfoZ7d6tdfVOBEaTtzEHU14p68=";
+
+    fetchSubmodules = true;
+    postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";
+  };
+
+  buildInputs = [
+    nodejs
+    gettext
+    (writeShellScriptBin "git" "true")
+  ];
+
+  cockpitSrc = cockpit.src;
+
+  postPatch = ''
+    mkdir -p pkg; cp -r $cockpitSrc/pkg/lib pkg
+    mkdir -p test; cp -r $cockpitSrc/test/common test
+
+    substituteInPlace Makefile \
+      --replace-fail '$(MAKE) package-lock.json' 'true' \
+      --replace-fail '$(COCKPIT_REPO_FILES) | tar x' "" \
+      --replace-fail '/usr/local' "$out"
+
+    patchShebangs build.js
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Featureful file browser for Cockpit";
+    homepage = "https://github.com/cockpit-project/cockpit-files";
+    changelog = "https://github.com/cockpit-project/cockpit-files/releases/tag/${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.lgpl21 ];
+    teams = [ lib.teams.cockpit ];
+  };
+})
