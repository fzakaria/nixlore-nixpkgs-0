From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] plakar-plugin-smb: init at 1.1.0
Date: Tue, 21 Jul 2026 13:53:02 +0000
Message-ID: <544227.patch.9e80a8b70f31@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/9e80a8b70f31ee76d3a218c140eea45d069cfb18
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar-plugin-smb/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-smb/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-smb/package.nix b/pkgs/by-name/pl/plakar-plugin-smb/package.nix
new file mode 100644
index 000000000000..81bd2a7cf885
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-smb/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-smb";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "smb/v${finalAttrs.version}";
+    hash = "sha256-hXrf9GWIiKa5k94bnU5bld45gITeZETchO5NiCQVpy0=";
+  };
+
+  vendorHash = "sha256-eSRPuw1lsRl1fow1Ml5WyRMmKI5sGBt4C1S6JSNNHrg=";
+
+  sourceRoot = "${finalAttrs.src.name}/smb";
+
+  subPackages = [
+    "plugin/importer"
+    "plugin/exporter"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/smb_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/smbImporter"
+    mv "$out/bin/exporter" "$dest/smbExporter"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar SMB integration (importer, exporter)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
