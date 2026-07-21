From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] plakar-plugin-proxmox: init at 1.1.0-rc.1
Date: Tue, 21 Jul 2026 13:52:58 +0000
Message-ID: <544227.patch.a72f9e152e60@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/a72f9e152e606b2780464fd117be69c424e8298f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plakar-plugin-proxmox/package.nix      | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-proxmox/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-proxmox/package.nix b/pkgs/by-name/pl/plakar-plugin-proxmox/package.nix
new file mode 100644
index 000000000000..eb276e469cb4
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-proxmox/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-proxmox";
+  version = "1.1.0-rc.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "proxmox/v${finalAttrs.version}";
+    hash = "sha256-Pl84JZlpV1agMzvnX1eIZxSiTHQDKUpzAVlXlN/rygQ=";
+  };
+
+  vendorHash = "sha256-6jARmuJlCHTKuqMhZGX7CXPG+K3Cht8P4jztAkU2fY4=";
+
+  sourceRoot = "${finalAttrs.src.name}/proxmox";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/proxmox_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/proxmoxImporter"
+    mv "$out/bin/exporter" "$dest/proxmoxExporter"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar Proxmox VE integration (vzdump backup and restore of VMs and containers)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
