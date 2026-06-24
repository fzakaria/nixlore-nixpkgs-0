From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tylax: init at 0.3.8
Date: Wed, 24 Jun 2026 13:28:21 +0000
Message-ID: <534947.patch.786e6368e092@nixpkgs.nixlore.dev>
In-Reply-To: <534947@nixpkgs.nixlore.dev>
References: <534947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534947/commits/786e6368e092cba0d746e7f0146379b7c6a8d881
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scipenai/tylax/releases/tag/v0.3.8
---
 pkgs/by-name/ty/tylax/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ty/tylax/package.nix

diff --git a/pkgs/by-name/ty/tylax/package.nix b/pkgs/by-name/ty/tylax/package.nix
new file mode 100644
index 000000000000..28835a19c38f
--- /dev/null
+++ b/pkgs/by-name/ty/tylax/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tylax";
+  version = "0.3.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scipenai";
+    repo = "tylax";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UWK7nnc2IVqr5T3I4K48qdvhUmOgR4ESJDGFs94w0sI=";
+  };
+
+  cargoHash = "sha256-ObOX8J6qYKMntO1wqJFZwiRa5fDSMXMO8svPAG0FFYM=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "High-performance bidirectional LaTeX and Typst converter";
+    homepage = "https://github.com/scipenai/tylax";
+    changelog = "https://github.com/scipenai/tylax/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "t2l";
+    maintainers = with lib.maintainers; [ kilianar ];
+    platforms = lib.platforms.unix;
+  };
+})
