From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: init at 11.0-20261114
Date: Sat, 14 Nov 2026 14:24:33 +0000
Message-ID: <588198.patch.eb758a39b7d4@nixpkgs.nixlore.dev>
In-Reply-To: <588198@nixpkgs.nixlore.dev>
References: <588198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588198/commits/eb758a39b7d466fdedd3d3060e062f65b64e9e8a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/proton-wineland-bin/package.nix        | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-wineland-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
new file mode 100644
index 000000000000..b288a0281515
--- /dev/null
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchzip,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+}:
+
+mkProtonBinDerivation (finalAttrs: {
+  pname = "proton-wineland-bin";
+  version = "11.0-20261114";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  steamDisplayName = "Proton-Wineland";
+
+  variants = {
+    x86_64-linux = {
+      src = fetchzip {
+        url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
+        hash = "sha256-ZK3kv9GvXhvgIgWG9XyewGmdFxiKu5cdpoC/u+Kf7A4=";
+      };
+
+      toolName = "proton-wineland-${finalAttrs.version}-x86_64";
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
+    description = "Proton distribution with native Wayland support and fixes across Wine, DXVK, VKD3D-Proton and Mesa";
+    longDescription = ''
+      Proton Wineland, part of the Salkim project, is a fork of Proton-CachyOS.
+
+      This is intended for use in the `programs.steam.extraCompatPackages` option only.
+    '';
+    homepage = "https://github.com/nanomatters/proton-salkim";
+    changelog = "https://github.com/nanomatters/proton-salkim/releases/tag/wineland-${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+  };
+})
