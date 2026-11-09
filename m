From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luxtorpeda-bin: init at 77.1.0
Date: Mon, 09 Nov 2026 22:49:54 +0000
Message-ID: <585753.patch.32c2574e837f@nixpkgs.nixlore.dev>
In-Reply-To: <585753@nixpkgs.nixlore.dev>
References: <585753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585753/commits/32c2574e837f0c327e70bb19928990fdbe7c1222
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luxtorpeda-bin/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/lu/luxtorpeda-bin/package.nix

diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
new file mode 100644
index 000000000000..23c58c38fdc6
--- /dev/null
+++ b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchzip,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+}:
+
+mkProtonBinDerivation (finalAttrs: {
+  pname = "luxtorpeda-bin";
+  version = "77.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  steamDisplayName = "Luxtorpeda";
+
+  variants = {
+    x86_64-linux = {
+      src = fetchzip {
+        url = "https://codeberg.org/luxtorpeda/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";
+        hash = "sha256-9UR+VRDvyUIBHr9j0+pdi3qtK6M878QsaDhwb2oe7ow=";
+      };
+      toolName = "Luxtorpeda";
+    };
+  };
+
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://codeberg.org/api/v1/repos/luxtorpeda/luxtorpeda/releases?pre-release=false&limit=1" \
+        | jq -er '.[0].tag_name | ltrimstr("v")'
+    '';
+  };
+
+  meta = {
+    description = "Steam Play compatibility tool to run games using native Linux engines";
+    homepage = "https://luxtorpeda.org";
+    changelog = "https://codeberg.org/luxtorpeda/luxtorpeda/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+  };
+})
