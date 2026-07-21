From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] plakar-plugin-ftp: init at 1.1.2
Date: Tue, 21 Jul 2026 13:52:53 +0000
Message-ID: <544227.patch.bb6dd26c4db9@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/bb6dd26c4db96e04f9589e2e3204a22345064046
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-ftp/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-ftp/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-ftp/package.nix b/pkgs/by-name/pl/plakar-plugin-ftp/package.nix
new file mode 100644
index 000000000000..703d0039b560
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-ftp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-ftp";
+  version = "1.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "ftp/v${finalAttrs.version}";
+    hash = "sha256-z+3t8ODXwjmUbTGvC3ZojQWHpyBVYzOuPahp2e58/DE=";
+  };
+
+  vendorHash = "sha256-r58IZ8Y2gf1Uot3AyHDJXNJx+1T8PK25801sA1GKyDs=";
+
+  sourceRoot = "${finalAttrs.src.name}/ftp";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/ftp_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/ftpImporter"
+    mv "$out/bin/exporter" "$dest/ftpExporter"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar FTP integration (importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
