From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.html-to-markdown: init at 3.23.4
Date: Fri, 06 Nov 2026 12:36:03 +0000
Message-ID: <583995.patch.0dc10f91efef@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/0dc10f91efef925be8b123ea840af27adc6e9362
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../html-to-markdown/default.nix              | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/html-to-markdown/default.nix

diff --git a/pkgs/development/python-modules/html-to-markdown/default.nix b/pkgs/development/python-modules/html-to-markdown/default.nix
new file mode 100644
index 000000000000..90d84f0745d3
--- /dev/null
+++ b/pkgs/development/python-modules/html-to-markdown/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "html-to-markdown";
+  version = "3.23.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xberg-io";
+    repo = "html-to-markdown";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8dSnsIOZMQEOEjSL9hGgjWjjB9zOuF9PsDPjl+DnJxg=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-aVVNvGJJSR946/pOrG7TJAuHpUjjug2Dh3R6N20jS/8=";
+  };
+
+  buildAndTestSubdir = "packages/python";
+
+  nativeBuildInputs = with rustPlatform; [
+    maturinBuildHook
+    cargoSetupHook
+  ];
+
+  pythonImportsCheck = [
+    "html_to_markdown"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -rf packages/python/html_to_markdown
+  '';
+
+  pytestFlags = [
+    "packages/python/tests"
+    "e2e/python/tests"
+  ];
+
+  disabledTests = [
+    "test_visitor_honors_tagged_link_and_image_actions"
+  ];
+
+  meta = {
+    description = "High-performance HTML to Markdown converter powered by Rust with a clean Python API";
+    homepage = "https://github.com/xberg-io/html-to-markdown";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2a68afc5bee..ebd480a2f722 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7937,6 +7937,8 @@ self: super: with self; {
 
   html-text = callPackage ../development/python-modules/html-text { };
 
+  html-to-markdown = callPackage ../development/python-modules/html-to-markdown { };
+
   html-void-elements = callPackage ../development/python-modules/html-void-elements { };
 
   html2image = callPackage ../development/python-modules/html2image { };
