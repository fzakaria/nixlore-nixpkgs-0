From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] plakar-plugin-rclone: init at 1.1.0-beta.10
Date: Tue, 21 Jul 2026 13:52:59 +0000
Message-ID: <544227.patch.193d311aa213@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/193d311aa213d823e3f58ea651ed9416117c36d8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plakar-plugin-rclone/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-rclone/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-rclone/package.nix b/pkgs/by-name/pl/plakar-plugin-rclone/package.nix
new file mode 100644
index 000000000000..d8778ba4e200
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-rclone/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-rclone";
+  version = "1.1.0-beta.10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "rclone/v${finalAttrs.version}";
+    hash = "sha256-XSwUoXtfaKIY6oVYGqs05rJm7RC6oKGXHKS/6zdmzRQ=";
+  };
+
+  vendorHash = "sha256-w1BKzziY0imRLs8PYhId4jvwKZLd9dWJrohDYsGEvvg=";
+
+  sourceRoot = "${finalAttrs.src.name}/rclone";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+    "plugin/storage"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/rclone_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/rclone-importer"
+    mv "$out/bin/exporter" "$dest/rclone-exporter"
+    mv "$out/bin/storage" "$dest/rclone-storage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar rclone integration (backup and restore via rclone remotes)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
