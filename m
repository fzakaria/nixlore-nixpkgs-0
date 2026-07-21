From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] plakar-plugin-s3: init at 1.1.5
Date: Tue, 21 Jul 2026 13:53:00 +0000
Message-ID: <544227.patch.de7209519321@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/de72095193211f674d847b17b58ca3b7f63b9451
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-s3/package.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-s3/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-s3/package.nix b/pkgs/by-name/pl/plakar-plugin-s3/package.nix
new file mode 100644
index 000000000000..8b53359e1ed6
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-s3/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-s3";
+  version = "1.1.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "s3/v${finalAttrs.version}";
+    hash = "sha256-kspJe3s+ucuFf4ylrQw7+ws2xZRN26/9fjPjSlyHVBc=";
+  };
+
+  vendorHash = "sha256-1QahkpFeVye8+jjkjE3YE4RDfeM9pvDth90kmm079Ik=";
+
+  sourceRoot = "${finalAttrs.src.name}/s3";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+    "plugin/storage"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/s3_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/s3Importer"
+    mv "$out/bin/exporter" "$dest/s3Exporter"
+    mv "$out/bin/storage" "$dest/s3Storage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar S3 integration (storage, importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
