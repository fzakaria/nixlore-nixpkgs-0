From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] plakar-plugin-gcs: init at 1.1.0
Date: Tue, 21 Jul 2026 13:52:54 +0000
Message-ID: <544227.patch.6fd8810c9c4f@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/6fd8810c9c4f860e46119ac965723a4710c1d176
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-gcs/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-gcs/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-gcs/package.nix b/pkgs/by-name/pl/plakar-plugin-gcs/package.nix
new file mode 100644
index 000000000000..fbde3a6d7222
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-gcs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-gcs";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "gcs/v${finalAttrs.version}";
+    hash = "sha256-aE2KJJ8dES3tkmDd15BXnP3JiUwmIgIEnNPbzoA8RrI=";
+  };
+
+  vendorHash = "sha256-bybNpbHKxZGapudUzUr2r7SiUUJNRQCuFJgZTziovuE=";
+
+  sourceRoot = "${finalAttrs.src.name}/gcs";
+
+  subPackages = [
+    "importer"
+    "exporter"
+    "storage"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/gcs_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/gcs-importer"
+    mv "$out/bin/exporter" "$dest/gcs-exporter"
+    mv "$out/bin/storage" "$dest/gcs-storage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar Google Cloud Storage integration (storage, importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
