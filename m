From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prton-rtsp-bin: init at 11.0-20260609-4
Date: Sat, 14 Nov 2026 08:57:59 +0000
Message-ID: <588028.patch.e86a4ea3ac22@nixpkgs.nixlore.dev>
In-Reply-To: <588028@nixpkgs.nixlore.dev>
References: <588028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588028/commits/e86a4ea3ac2212532296024c3ddf99fad1b76756
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-rtsp-bin/package.nix | 47 +++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-rtsp-bin/package.nix

diff --git a/pkgs/by-name/pr/proton-rtsp-bin/package.nix b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
new file mode 100644
index 000000000000..3a85d2eb17db
--- /dev/null
+++ b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
+  fetchzip,
+}:
+mkProtonBinDerivation (finalAttrs: {
+  steamDisplayName = "Proton-RTSP";
+
+  pname = "proton-rtsp-bin";
+  version = "11.0-20260609-4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  variants = {
+    "x86_64-linux" = {
+      toolName = "proton-rtsp-${finalAttrs.version}";
+      src = fetchzip {
+        url = "https://github.com/SpookySkeletons/proton-ge-rtsp/releases/download/proton-rtsp-${finalAttrs.version}/proton-rtsp-${finalAttrs.version}.tar.gz";
+        hash = "sha256-ENLAPkz6PhqBpGibwjnWJE8NEnUnmoM81IuPQB9Ufoc=";
+      };
+    };
+  };
+
+  # Upstream tags releases as `proton-rtsp-<version>`; older `GE-Proton*-rtsp*` tags are ignored
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://api.github.com/repos/SpookySkeletons/proton-ge-rtsp/releases" \
+        | jq -er 'map(select(.prerelease == false and (.tag_name | startswith("proton-rtsp-"))))
+          | .[0].tag_name | ltrimstr("proton-rtsp-")'
+    '';
+  };
+
+  meta = {
+    description = ''
+      Compatibility tool for Steam Play based on Wine and additional components, with patches for VR social games.
+
+      (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
+    '';
+    homepage = "https://github.com/SpookySkeletons/proton-ge-rtsp";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      mistyttm
+    ];
+  };
+})
