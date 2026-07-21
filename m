From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] plakar-plugin-etcd: init at 1.1.0
Date: Tue, 21 Jul 2026 13:52:52 +0000
Message-ID: <544227.patch.b1cd9634f135@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/b1cd9634f135bac445843abce1cd14b3034c8368
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pl/plakar-plugin-etcd/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-etcd/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-etcd/package.nix b/pkgs/by-name/pl/plakar-plugin-etcd/package.nix
new file mode 100644
index 000000000000..7d21af208c8b
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-etcd/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-etcd";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "etcd/v${finalAttrs.version}";
+    hash = "sha256-8yFfZgHmMrYSUgj9BP6YyYGh76VOcNOcLNlU1aoOsgA=";
+  };
+
+  vendorHash = "sha256-Aujoj2xbPBIgeKQrmu0snVMr8MoWpuD2jEBQcuR60Q4=";
+
+  sourceRoot = "${finalAttrs.src.name}/etcd";
+
+  subPackages = [
+    "cmd/importer"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/etcd_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/importer" "$dest/etcd-importer"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar etcd integration (importer)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
