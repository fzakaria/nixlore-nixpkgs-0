From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] plakar-plugin-sqlite: init at 1.0.5
Date: Tue, 21 Jul 2026 13:53:03 +0000
Message-ID: <544227.patch.67b215ee81d5@nixpkgs.nixlore.dev>
In-Reply-To: <544227@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227/commits/67b215ee81d569e861bba16198aac0aa6a1cb9e9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plakar-plugin-sqlite/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar-plugin-sqlite/package.nix

diff --git a/pkgs/by-name/pl/plakar-plugin-sqlite/package.nix b/pkgs/by-name/pl/plakar-plugin-sqlite/package.nix
new file mode 100644
index 000000000000..ebf520037e38
--- /dev/null
+++ b/pkgs/by-name/pl/plakar-plugin-sqlite/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plakar-plugin-sqlite";
+  version = "1.0.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "integrations";
+    tag = "sqlite/v${finalAttrs.version}";
+    hash = "sha256-NDz3FDeg5CVONYdfNM5Kfv+A2I/axjxJfilAMSDtDVg=";
+  };
+
+  vendorHash = "sha256-WUgVdxlP/RTJTDl2htIvotPCF+uHs3rDKtlwxO6mDaI=";
+
+  sourceRoot = "${finalAttrs.src.name}/sqlite";
+
+  subPackages = [
+    "plugin/storage"
+  ];
+
+  postInstall = ''
+    dest="$out/share/plakar/plugins/v1.1.0/sqlite_v${finalAttrs.version}_$(go env GOOS)_$(go env GOARCH)"
+    mkdir -p "$dest"
+    install -m0644 manifest.yaml "$dest/manifest.yaml"
+    mv "$out/bin/storage" "$dest/sqliteStorage"
+    rmdir "$out/bin" 2>/dev/null || true
+  '';
+
+  meta = {
+    description = "Plakar SQLite integration (storage)";
+    homepage = "https://github.com/PlakarKorp/integrations";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
