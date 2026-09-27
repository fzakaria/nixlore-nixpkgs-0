From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lorry: init at 3.1.1
Date: Sun, 27 Sep 2026 12:31:27 +0000
Message-ID: <567473.patch.f606f9248e5c@nixpkgs.nixlore.dev>
In-Reply-To: <567473@nixpkgs.nixlore.dev>
References: <567473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567473/commits/f606f9248e5c3f0d001a83bbb1de3ef9e2cacd6c
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lorry/package.nix | 85 +++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/lo/lorry/package.nix

diff --git a/pkgs/by-name/lo/lorry/package.nix b/pkgs/by-name/lo/lorry/package.nix
new file mode 100644
index 000000000000..c00c727e6a95
--- /dev/null
+++ b/pkgs/by-name/lo/lorry/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  nix-update-script,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  openssl,
+  sqlite,
+  cacert,
+
+  # Test dependency for SQL queries
+  sqlx-cli,
+
+  # nativeCheckInputs
+  addBinToPathHook,
+  versionCheckHook,
+  gitMinimal,
+
+  # Optional features (GitHub mirroring)
+  withGitHub ? false,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lorry";
+  version = "3.1.1";
+
+  src = fetchFromGitLab {
+    group = "CodethinkLabs";
+    owner = "lorry";
+    repo = "lorry2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fJ57qJTh0+OyXldMuNEgT1jKXue7npfa2UhzURd+b6Y=";
+  };
+
+  cargoHash = "sha256-QwCpjK0JZl1ExDSuD3O0Ony3E7LLO9/DgfE4OtuOYtU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  buildFeatures = lib.optional withGitHub "github";
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    SQLX_OFFLINE = true;
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    versionCheckHook
+    gitMinimal
+    sqlx-cli
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://gitlab.com/CodethinkLabs/lorry/lorry2/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "High performance software asset mirroring system";
+    downloadPage = "https://gitlab.com/CodethinkLabs/lorry/lorry2";
+    homepage = "https://lorry.software";
+    license = lib.licenses.asl20;
+    mainProgram = "lorry";
+    maintainers = with lib.maintainers; [ shymega ];
+    platforms = lib.platforms.linux;
+  };
+})
