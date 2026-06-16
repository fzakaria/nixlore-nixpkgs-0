From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkslides: init at 2.0.18
Date: Tue, 16 Jun 2026 10:41:53 +0000
Message-ID: <532279.patch.f3a80ee78ec6@nixpkgs.nixlore.dev>
In-Reply-To: <532279@nixpkgs.nixlore.dev>
References: <532279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532279/commits/f3a80ee78ec67ba8d15b755367f50ad0a6549b41
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/mk/mkslides/package.nix | 60 ++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkslides/package.nix

diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
new file mode 100644
index 000000000000..fc823983a0ca
--- /dev/null
+++ b/pkgs/by-name/mk/mkslides/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  fetchpatch2,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mkslides";
+  version = "2.0.18";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-pxCnoU03xuOZoLctSX4HbxprTGvBLCtawojnqgdVT6M=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/MartenBE/mkslides/commit/2ffc01714ef55c979afe2528acdcedb49e773f2f.patch?full_index=1";
+      hash = "sha256-a4SsOF9oevcoUhajC//hieAh7JkhW2rfwHjoCuRwBho=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.23,<0.9.0" "uv_build"
+  '';
+
+  build-system = with python3Packages; [ uv-build ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    click
+    emoji
+    jinja2
+    jsonschema
+    livereload
+    markdown
+    natsort
+    omegaconf
+    python-frontmatter
+    pyyaml
+    rich
+    treelib
+    types-beautifulsoup4
+    types-markdown
+  ];
+
+  meta = {
+    description = "Build static HTML slideshow files from Markdown files.";
+    homepage = "https://github.com/MartenBE/mkslides";
+    changelog = "https://github.com/MartenBE/mkslides/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "mkslides";
+  };
+
+  __structuredAttrs = true;
+})
