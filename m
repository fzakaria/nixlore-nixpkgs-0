From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cockpit-machines: init at 346
Date: Mon, 29 Sep 2025 01:43:59 +0000
Message-ID: <447043.patch.67481c594a9c@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043/commits/67481c594a9c732b074ab784ec2c30d0b26c2181
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/co/cockpit-machines/package.nix | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/co/cockpit-machines/package.nix

diff --git a/pkgs/by-name/co/cockpit-machines/package.nix b/pkgs/by-name/co/cockpit-machines/package.nix
new file mode 100644
index 000000000000..742f72328bac
--- /dev/null
+++ b/pkgs/by-name/co/cockpit-machines/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  cockpit,
+  nodejs,
+  gettext,
+  writeShellScriptBin,
+  fetchFromGitHub,
+  gitUpdater,
+  libosinfo,
+  osinfo-db,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cockpit-machines";
+  version = "346";
+
+  src = fetchFromGitHub {
+    owner = "cockpit-project";
+    repo = "cockpit-machines";
+    tag = finalAttrs.version;
+    hash = "sha256-fsEmxJ/9w4NbjgKhb4JTFY94FFTc735+ZQ8YieLQVpA=";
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
+    substituteInPlace src/manifest.json \
+      --replace-fail '"/usr/share/dbus-1/system.d/org.libvirt.conf"' '"/etc/systemd/system/libvirt-dbus.service"'
+
+    patchShebangs build.js
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+    cockpitPath = [
+      libosinfo
+      osinfo-db
+    ];
+  };
+
+  meta = {
+    description = "Cockpit UI for virtual machines";
+    homepage = "https://github.com/cockpit-project/cockpit-machines";
+    changelog = "https://github.com/cockpit-project/cockpit-machines/releases/tag/${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.lgpl21 ];
+    teams = [ lib.teams.cockpit ];
+  };
+})
