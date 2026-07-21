From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] plakar-plugin-sftp: init at 1.1.4
Date: Tue, 21 Jul 2026 13:53:01 +0000
Message-ID: <544227.patch.2dbf06ce2479@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/2dbf06ce2479c7af347146e66000df1ff57e77d0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pl/plakar-plugin-sftp/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-sftp/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-sftp/package.nix b/pkgs/by-name/pl/plakar-plugin-sftp/package.nix
new file mode 100644
index 000000000000..2f63f0421d5f
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-sftp/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-sftp";
+  version = "1.1.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "sftp/v${finalAttrs.version}";
+    hash = "sha256-sGzIzHDxWW2htnA6xpZDDJ0a4+8fQQmScswFNQqmkRY=";
+  };
+
+  vendorHash = "sha256-zfvvax8cO0fqOxgBGn1pEpD+FbBGONwy+87GgzK75J8=";
+
+  sourceRoot = "${finalAttrs.src.name}/sftp";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+    "plugin/storage"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/sftp_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/sftpImporter"
+    mv "$out/bin/exporter" "$dest/sftpExporter"
+    mv "$out/bin/storage" "$dest/sftpStorage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar SFTP integration (storage, importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
