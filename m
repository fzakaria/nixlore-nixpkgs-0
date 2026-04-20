From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isbntools: init at 4.3.29
Date: Mon, 20 Apr 2026 16:33:25 +0000
Message-ID: <511790.patch.e8b6df7b6e60@nixpkgs.nixlore.dev>
In-Reply-To: <511790@nixpkgs.nixlore.dev>
References: <511790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511790/commits/e8b6df7b6e60075ef78607a0fd6a8fbf0ee78176
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isbntools/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/is/isbntools/package.nix

diff --git a/pkgs/by-name/is/isbntools/package.nix b/pkgs/by-name/is/isbntools/package.nix
new file mode 100644
index 000000000000..0b064aacc981
--- /dev/null
+++ b/pkgs/by-name/is/isbntools/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "isbntools";
+  version = "4.3.29";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xlcnd";
+    repo = "isbntools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s47y14YHL/ihAUCnneDcTlyVQj3rUgUnBLD2dPBGD/Y=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    isbnlib
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTests = [
+    # Require a network connection
+    "test_doi2tex"
+    "test_renfile"
+    "test_rencwdfiles"
+    "test_shelvecache_meta"
+    "test_shelvecache_editions"
+    "test_shelvecache_setget"
+    "test_shelvecache_contains"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Tools to validate, clean, transform, hyphenate and get metadata for ISBNs";
+    homepage = "https://github.com/xlcnd/isbntools";
+    changelog = "https://github.com/xlcnd/isbntools/releases/tag/v${finalAttrs.version}";
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    license = with lib.licenses; [ lgpl3Plus ];
+    maintainers = with lib.maintainers; [ jwillikers ];
+  };
+})
