From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend-cli: init at 1.19.0
Date: Fri, 14 Aug 2026 13:09:39 +0000
Message-ID: <552646.patch.4e47c294540f@nixpkgs.nixlore.dev>
In-Reply-To: <552646@nixpkgs.nixlore.dev>
References: <552646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552646/commits/4e47c294540f233365aded2467bf339789270e77
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend-cli/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/lo/localsend-cli/package.nix

diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
new file mode 100644
index 000000000000..02f72c28621f
--- /dev/null
+++ b/pkgs/by-name/lo/localsend-cli/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "localsend-cli";
+  version = "1.19.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "localsend";
+    repo = "localsend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9HDKDdYhiDow71C3xlgkBNnTFKM18QoTa3YADh6Dz88=";
+  };
+
+  cargoHash = "sha256-Wkkn+gpYcvmYTVejwuq9PfVsfFm3IwwZQpRUuC7Ir8M=";
+
+  buildAndTestSubdir = "cli";
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source cross-platform alternative to AirDrop (cli version)";
+    homepage = "https://github.com/localsend/localsend";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "localsend-cli";
+  };
+})
