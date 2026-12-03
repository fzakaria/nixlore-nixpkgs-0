From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iets: init at 0.3.0
Date: Thu, 03 Dec 2026 09:52:04 +0000
Message-ID: <597008.patch.405fbd56680b@nixpkgs.nixlore.dev>
In-Reply-To: <597008@nixpkgs.nixlore.dev>
References: <597008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597008/commits/405fbd56680bc5b08e372e6f617177e9e345f40c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ie/iets/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ie/iets/package.nix

diff --git a/pkgs/by-name/ie/iets/package.nix b/pkgs/by-name/ie/iets/package.nix
new file mode 100644
index 000000000000..8134c40fd01d
--- /dev/null
+++ b/pkgs/by-name/ie/iets/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  zstd,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iets";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "numtide";
+    repo = "iets";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ha54qPd8zLns/VhqLHMZS7rPCakrY2WVQKuJm/VfvpA=";
+  };
+
+  cargoHash = "sha256-mlTAAo/BuV1VcItkUCpkQc5ED/rwUGK4wH7Lvps/aZo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast Nix evaluator and remote-build client in Rust";
+    homepage = "https://github.com/numtide/iets";
+    changelog = "https://github.com/numtide/iets/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mic92
+      zimbatm
+    ];
+    mainProgram = "iets";
+  };
+})
