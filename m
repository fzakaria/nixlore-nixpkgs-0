From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: init at 11.0-20261114
Date: Sat, 14 Nov 2026 14:24:34 +0000
Message-ID: <588198.patch.6f3ccdfe1bcc@nixpkgs.nixlore.dev>
In-Reply-To: <588198@nixpkgs.nixlore.dev>
References: <588198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588198/commits/6f3ccdfe1bcc2519890aeedb874cb2fdc5bbbc8a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/proton-wineland-v3-bin/package.nix     | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
new file mode 100644
index 000000000000..ea01caa7a8e1
--- /dev/null
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchzip,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+}:
+
+mkProtonBinDerivation (finalAttrs: {
+  pname = "proton-wineland-v3-bin";
+  version = "11.0-20261114";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  steamDisplayName = "Proton-Wineland-v3";
+
+  variants = {
+    x86_64-linux = {
+      src = fetchzip {
+        url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
+        hash = "sha256-Z53UQjQBDQy0h5MCGD5YczBN9axlUR0TWm/bavnHx0o=";
+      };
+
+      toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
+    };
+  };
+
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://api.github.com/repos/nanomatters/proton-salkim/releases" \
+        | jq -er 'map(select(.prerelease == false and (.tag_name | test("^wineland-[0-9]")))) | .[0].tag_name | ltrimstr("wineland-")'
+    '';
+  };
+
+  meta = {
+    description = "Proton distribution with native Wayland support, built for x86-64-v3 processors";
+    longDescription = ''
+      Proton Wineland, part of the Salkim project, is a fork of Proton-CachyOS.
+      This build requires an x86-64-v3 processor, which supports AVX2.
+
+      This is intended for use in the `programs.steam.extraCompatPackages` option only.
+    '';
+    homepage = "https://github.com/nanomatters/proton-salkim";
+    changelog = "https://github.com/nanomatters/proton-salkim/releases/tag/wineland-${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+  };
+})
