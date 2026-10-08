From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firecrawl-anydoc: init at 0.2.4
Date: Thu, 08 Oct 2026 21:12:40 +0000
Message-ID: <571875.patch.574bcfa4be2e@nixpkgs.nixlore.dev>
In-Reply-To: <571875@nixpkgs.nixlore.dev>
References: <571875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571875/commits/574bcfa4be2e2dc6ab433ee70050ba7b75e66ad4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firecrawl-anydoc/default.nix              | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/firecrawl-anydoc/default.nix

diff --git a/pkgs/development/python-modules/firecrawl-anydoc/default.nix b/pkgs/development/python-modules/firecrawl-anydoc/default.nix
new file mode 100644
index 000000000000..165df6bfd403
--- /dev/null
+++ b/pkgs/development/python-modules/firecrawl-anydoc/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "firecrawl-anydoc";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "firecrawl";
+    repo = "anydoc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rGv3Bh+zmF9xFUgf8RaSmfyB/gfuQ13iC389i6VZIlM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  # The workspace root is outside of `sourceRoot`, hence not writable
+  env.CARGO_TARGET_DIR = "./target";
+
+  cargoRoot = "..";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      sourceRoot
+      ;
+    hash = "sha256-yhW5HSzVrZCms4x36J2NGIn1e5YLIgjuNKXM9EJ9J8c=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r anydoc/
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Convert documents (doc, docx, odt, rtf, epub, pdf, presentations, spreadsheets, csv) to GitHub-Flavored Markdown";
+    changelog = "https://github.com/firecrawl/anydoc/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/firecrawl/anydoc";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bab3400bde4..70e20f55b698 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6135,6 +6135,8 @@ self: super: with self; {
 
   firebase-messaging = callPackage ../development/python-modules/firebase-messaging { };
 
+  firecrawl-anydoc = callPackage ../development/python-modules/firecrawl-anydoc { };
+
   firecrawl-py = callPackage ../development/python-modules/firecrawl-py { };
 
   firedrake = callPackage ../development/python-modules/firedrake { };
