From: "Jannis" <git@jannis.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-cachyos-slr-bin: init at cachyos-11.0-20260602-slr
Date: Mon, 18 May 2026 21:26:39 +0000
Message-ID: <521722.patch.0ffbcfcc8dc1@nixpkgs.nixlore.dev>
In-Reply-To: <521722@nixpkgs.nixlore.dev>
References: <521722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521722/commits/0ffbcfcc8dc1caa61c45e653cf45e4e681a6a72a
X-GitHub-Login: Karrfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/proton-cachyos-slr-bin/package.nix     | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-cachyos-slr-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-cachyos-slr-bin/package.nix b/pkgs/by-name/pr/proton-cachyos-slr-bin/package.nix
new file mode 100644
index 000000000000..c47ebcb51e4c
--- /dev/null
+++ b/pkgs/by-name/pr/proton-cachyos-slr-bin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchzip,
+  writeScript,
+  proton-ge-bin,
+
+  steamDisplayName ? "Proton CachyOS slr",
+}:
+proton-ge-bin.overrideAttrs (
+  finalAttrs: _: {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    inherit steamDisplayName;
+
+    pname = "proton-cachyos-slr-bin";
+    version = "cachyos-11.0-20260602-slr";
+
+    src = fetchzip {
+      url = "https://github.com/CachyOS/proton-cachyos/releases/download/${finalAttrs.version}/proton-${finalAttrs.version}-x86_64.tar.xz";
+      hash = "sha256-m/B+WBVJZBpLUvzZZwJ4hGfjbzmohP7TBhfVt5bCzNQ=";
+    };
+
+    preFixup = ''
+      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+        --replace-fail "proton-${finalAttrs.version}-x86_64" "${steamDisplayName}"
+    '';
+
+    passthru.updateScript = writeScript "update-proton-cachyos-slr" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq common-updater-scripts
+      repo="https://api.github.com/repos/CachyOS/proton-cachyos/releases/latest"
+      version="$(curl -sL "$repo" | jq '.tag_name' --raw-output)"
+      update-source-version proton-cachyos-slr-bin "$version"
+    '';
+
+    meta = {
+      description = ''
+        Compatibility tool for Steam Play based on Wine and additional components.
+        This version is build against the Steam Linux Runtime (SLR).
+
+        (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
+      '';
+      homepage = "https://github.com/CachyOS/proton-cachyos";
+      license = lib.licenses.bsd3;
+      maintainers = with lib.maintainers; [
+        Karrfy
+      ];
+      platforms = [ "x86_64-linux" ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    };
+  }
+)
