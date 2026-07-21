From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] plakar-plugin-nfs: init at 1.1.0
Date: Tue, 21 Jul 2026 13:52:57 +0000
Message-ID: <544227.patch.6df46c975a8f@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/6df46c975a8fa2f8e15aaa8ac003abc26528ff3b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-nfs/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-nfs/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-nfs/package.nix b/pkgs/by-name/pl/plakar-plugin-nfs/package.nix
new file mode 100644
index 000000000000..52e68aef2d57
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-nfs/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-nfs";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "nfs/v${finalAttrs.version}";
+    hash = "sha256-skCtgOjoOot34E50FOBSSWyDzXV2Sm0YqyFCUmCJjb4=";
+  };
+
+  vendorHash = "sha256-ge35t2V0DaYlpv9BQ5uK+YSjmbbBI+l+ipQxNZrYyeM=";
+
+  sourceRoot = "${finalAttrs.src.name}/nfs";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/nfs_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/nfsImporter"
+    mv "$out/bin/exporter" "$dest/nfsExporter"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar NFS integration (importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
