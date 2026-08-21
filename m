From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.stream-inflate: init at 0.0.43
Date: Fri, 21 Aug 2026 19:31:40 +0000
Message-ID: <555175.patch.41113aac48b2@nixpkgs.nixlore.dev>
In-Reply-To: <555175@nixpkgs.nixlore.dev>
References: <555175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555175/commits/41113aac48b2dcf84e0a4ead24a538ba872fce5f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uncompress Deflate and Deflate64 streams

https://github.com/michalc/stream-inflate
---
 .../python-modules/stream-inflate/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/stream-inflate/default.nix

diff --git a/pkgs/development/python-modules/stream-inflate/default.nix b/pkgs/development/python-modules/stream-inflate/default.nix
new file mode 100644
index 000000000000..15316e5c8d19
--- /dev/null
+++ b/pkgs/development/python-modules/stream-inflate/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  nix-update-script,
+  pyprojectVersionPatchHook,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stream-inflate";
+  version = "0.0.43";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "michalc";
+    repo = "stream-inflate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GWO262lMKk5RlMvW4SaTk1WCQZjP7ZzTzMMvOXyEtfU=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "stream_inflate" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Uncompress Deflate and Deflate64 streams";
+    homepage = "https://github.com/michalc/stream-inflate";
+    changelog = "https://github.com/michalc/stream-inflate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33c1ef2ce8ae..bb388398c7db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19952,6 +19952,8 @@ self: super: with self; {
 
   strct = callPackage ../development/python-modules/strct { };
 
+  stream-inflate = callPackage ../development/python-modules/stream-inflate { };
+
   streamcontroller-plugin-tools =
     callPackage ../development/python-modules/streamcontroller-plugin-tools
       { };
