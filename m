From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] diego: init at 0.23.0
Date: Mon, 28 Sep 2026 06:09:39 +0000
Message-ID: <567749.patch.05b0735b2bfe@nixpkgs.nixlore.dev>
In-Reply-To: <567749@nixpkgs.nixlore.dev>
References: <567749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567749/commits/05b0735b2bfeed954c87b14b7b4903b0004968ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Active Directory security diagnostics

https://github.com/kent-tokyo/diego
---
 pkgs/by-name/di/diego/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/di/diego/package.nix

diff --git a/pkgs/by-name/di/diego/package.nix b/pkgs/by-name/di/diego/package.nix
new file mode 100644
index 000000000000..3e61d1a0ce10
--- /dev/null
+++ b/pkgs/by-name/di/diego/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "diego";
+  version = "0.23.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kent-tokyo";
+    repo = "diego";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ufuDdnjM2Hnhpqu1D3/qXfr5Mjur3tdi+e14Yn88VCo=";
+  };
+
+  cargoHash = "sha256-GXyQZaj1CGAJutOup36I39xYKMW7VWkMN5q7e2fPsWQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Active Directory security diagnostics";
+    homepage = "https://github.com/kent-tokyo/diego";
+    changelog = "https://github.com/kent-tokyo/diego/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "diego";
+  };
+})
