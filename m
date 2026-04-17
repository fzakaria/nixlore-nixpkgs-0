From: "Jakub Kozlowski" <jakub.kozlowski@siriusxm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakecloud: init at 0.9.2
Date: Fri, 17 Apr 2026 01:42:06 +0000
Message-ID: <510759.patch.764b818d4fbb@nixpkgs.nixlore.dev>
In-Reply-To: <510759@nixpkgs.nixlore.dev>
References: <510759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510759/commits/764b818d4fbb70c5dbe34cf7df444df0ad049b00
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakecloud/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fa/fakecloud/package.nix

diff --git a/pkgs/by-name/fa/fakecloud/package.nix b/pkgs/by-name/fa/fakecloud/package.nix
new file mode 100644
index 000000000000..f0b9c6b8d7b5
--- /dev/null
+++ b/pkgs/by-name/fa/fakecloud/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "fakecloud";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "faiscadev";
+    repo = "fakecloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0XgamS2ReW1GCxX0s8grhFDWDCyY6GDmPr82Lg42urA=";
+  };
+
+  cargoHash = "sha256-ROd/Us0H0KnD/oeorGScoqR74BtXqC1Xfb+fxXQWhKM=";
+
+  # Conformance tests require a running fakecloud instance
+  doCheck = false;
+
+  meta = {
+    description = "Local AWS cloud emulator for integration testing and local development";
+    longDescription = ''
+      fakecloud is a free, open-source local AWS emulator. It runs as a single
+      binary with no account or auth token required, accepting connections at
+      http://localhost:4566. It supports 22 AWS services with real end-to-end
+      integrations (e.g. EventBridge → Step Functions, S3 → Lambda), stateful
+      services (Lambda in Docker, RDS with real Postgres/MySQL/MariaDB,
+      ElastiCache with real Redis/Valkey), and first-party test SDKs for
+      TypeScript, Python, Go, PHP, Java, and Rust.
+    '';
+    homepage = "https://fakecloud.dev/";
+    changelog = "https://github.com/faiscadev/fakecloud/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ kubukoz ];
+    mainProgram = "fakecloud";
+  };
+})
