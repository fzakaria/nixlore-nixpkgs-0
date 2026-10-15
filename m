From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cashu-cdk: init at 0.18.3
Date: Thu, 15 Oct 2026 16:09:32 +0000
Message-ID: <574516.patch.0a48ad88b855@nixpkgs.nixlore.dev>
In-Reply-To: <574516@nixpkgs.nixlore.dev>
References: <574516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574516/commits/0a48ad88b855a3bcf61cb6e7d1e31c10abe5ef8d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cashu-cdk/package.nix | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ca/cashu-cdk/package.nix

diff --git a/pkgs/by-name/ca/cashu-cdk/package.nix b/pkgs/by-name/ca/cashu-cdk/package.nix
new file mode 100644
index 000000000000..c61f1f4bfe37
--- /dev/null
+++ b/pkgs/by-name/ca/cashu-cdk/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  openssl,
+  sqlite,
+  zlib,
+  cacert,
+  testers,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cashu-cdk";
+  version = "0.18.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cashubtc";
+    repo = "cdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TzMKmLZtuSnjL+tw/nEPMAIxIl3iGJT62fa0w9eG6Cw=";
+  };
+
+  cargoHash = "sha256-IkGOISP+/d3KMbZJJGmjn95yF8kHU5r+I3kNX0T1ppE=";
+
+  cargoBuildFlags = [
+    "--package=cdk-cli"
+    "--package=cdk-mintd"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+    zlib
+  ];
+
+  nativeCheckInputs = [ cacert ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+    PROTOC = lib.getExe protobuf;
+    PROTOC_INCLUDE = "${protobuf}/include";
+  };
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      cdk-cli = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "cdk-cli --version";
+      };
+      cdk-mintd = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "cdk-mintd --version";
+      };
+    };
+  };
+
+  meta = {
+    description = "Cashu wallet CLI and mint daemon";
+    homepage = "https://github.com/cashubtc/cdk";
+    changelog = "https://github.com/cashubtc/cdk/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ prusnak ];
+    mainProgram = "cdk-cli";
+  };
+})
