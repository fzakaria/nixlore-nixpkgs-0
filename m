From: "Jono Chang" <j.g.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untangle: init at 0.2.0
Date: Mon, 16 Feb 2026 08:39:17 +0000
Message-ID: <490973.patch.7c76da9fbde4@nixpkgs.nixlore.dev>
In-Reply-To: <490973@nixpkgs.nixlore.dev>
References: <490973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490973/commits/7c76da9fbde485c684f3d8718e275b5642d7f6ca
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untangle/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/un/untangle/package.nix

diff --git a/pkgs/by-name/un/untangle/package.nix b/pkgs/by-name/un/untangle/package.nix
new file mode 100644
index 000000000000..5aa84c0249d4
--- /dev/null
+++ b/pkgs/by-name/un/untangle/package.nix
@@ -0,0 +1,68 @@
+# This file goes in nixpkgs at: pkgs/by-name/un/untangle/package.nix
+#
+# To get the real cargoHash, set it to lib.fakeHash, run `nix-build -A untangle`,
+# and the error output will contain the correct hash.
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  openssl,
+  libgit2,
+  zlib,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "untangle";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jonochang";
+    repo = "untangle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qjwglo9YNBelLq6wM0QOSspi63qoUyz128Xh1fVRJ50=";
+  };
+
+  cargoHash = "sha256-+7gsk5YigKZ7KEtkrzFaaelAmiABAkc8DYwBnaZwqD0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    openssl
+    libgit2
+    zlib
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = "1";
+    LIBGIT2_NO_VENDOR = "1";
+  };
+
+  # Integration tests require git repos and filesystem fixtures
+  checkFlags = [
+    "--skip=integration"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "untangle --version";
+  };
+
+  meta = {
+    description = "Module-level dependency graph analyzer for Go, Python, Ruby, and Rust";
+    homepage = "https://github.com/jonochang/untangle";
+    changelog = "https://github.com/jonochang/untangle/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ jonochang ];
+    mainProgram = "untangle";
+    platforms = lib.platforms.unix;
+  };
+})
