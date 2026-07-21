From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] plakar-plugin-k8s: init at 1.1.7
Date: Tue, 21 Jul 2026 13:52:56 +0000
Message-ID: <544227.patch.436a2eae4e93@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/436a2eae4e938b5cf3c2f37e92027140155c1836
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-k8s/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-k8s/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-k8s/package.nix b/pkgs/by-name/pl/plakar-plugin-k8s/package.nix
new file mode 100644
index 000000000000..755fbebaa3a9
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-k8s/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-k8s";
+  version = "1.1.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "k8s/v${finalAttrs.version}";
+    hash = "sha256-eGNLeKhb/jc8RvYlwPkOVDlN8tCO9Rmv8AACDYPK3D8=";
+  };
+
+  vendorHash = "sha256-HXuIiO5rxqA5vNOvFD+wlP08uACnDhwBO9Au62i65sE=";
+
+  sourceRoot = "${finalAttrs.src.name}/k8s";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+    "plugin/inventory"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/k8s_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/k8s-importer"
+    mv "$out/bin/exporter" "$dest/k8s-exporter"
+    mv "$out/bin/inventory" "$dest/k8s-inventory"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar Kubernetes integration (importer, exporter, inventory)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
