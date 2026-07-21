From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] plakar-plugin-imap: init at 1.1.0
Date: Tue, 21 Jul 2026 13:52:55 +0000
Message-ID: <544227.patch.fa6680c104c2@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/fa6680c104c277c117e02c97a2772987cd7eeaea
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pl/plakar-plugin-imap/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-imap/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-imap/package.nix b/pkgs/by-name/pl/plakar-plugin-imap/package.nix
new file mode 100644
index 000000000000..fc40f45225c8
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-imap/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-imap";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "imap/v${finalAttrs.version}";
+    hash = "sha256-qjHNitOT7Qkb3FGlDICWs3y+hVCTVORINabKa3yIQJs=";
+  };
+
+  vendorHash = "sha256-f6AAGhjVfqCr89Qr7es4AODjAMruzHOuWjz8DPA4TW8=";
+
+  sourceRoot = "${finalAttrs.src.name}/imap";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+    "plugin/store"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/imap_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/imapImporter"
+    mv "$out/bin/exporter" "$dest/imapExporter"
+    mv "$out/bin/store" "$dest/imapStorage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar IMAP integration (storage, importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
