From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] proton-cachyos-bin: init at 11.0-20261015
Date: Sat, 14 Nov 2026 01:43:49 +0000
Message-ID: <587931.patch.8a08a3234dd0@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/8a08a3234dd019d64df3b568567262856042db47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/proton-cachyos-bin/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-cachyos-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-cachyos-bin/package.nix b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
new file mode 100644
index 000000000000..8142cc058346
--- /dev/null
+++ b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+  fetchzip,
+}:
+mkProtonBinDerivation (finalAttrs: {
+  steamDisplayName = "Proton-CachyOS";
+
+  pname = "proton-cachyos-bin";
+  version = "11.0-20261015";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  variants = {
+    "x86_64-linux" = {
+      toolName = "proton-cachyos-${finalAttrs.version}-slr-x86_64";
+      src = fetchzip {
+        url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-x86_64.tar.xz";
+        hash = "sha256-Vb1AvDQLIpgxr3ABPMstM3DFRN1tfUD+6OnhQirMnAQ=";
+      };
+    };
+    "aarch64-linux" = {
+      toolName = "proton-cachyos-${finalAttrs.version}-slr-arm64";
+      src = fetchzip {
+        url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-arm64.tar.xz";
+        hash = "sha256-xV683d43wjkDyERXknf4yDzQbWVlD3w+Wo4H6AxeIis=";
+      };
+    };
+  };
+
+  # Upstream tags releases as `cachyos-<version>-slr`
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://api.github.com/repos/CachyOS/proton-cachyos/releases" \
+        | jq -er 'map(select(.prerelease == false and (.tag_name | startswith("cachyos-") and endswith("-slr"))))
+          | .[0].tag_name | ltrimstr("cachyos-") | rtrimstr("-slr")'
+    '';
+  };
+
+  meta = {
+    description = ''
+      Compatibility tool for Steam Play based on Wine and additional components.
+
+      (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
+    '';
+    homepage = "https://github.com/CachyOS/proton-cachyos";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      mistyttm
+    ];
+  };
+})
