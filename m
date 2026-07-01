From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretix.plugins.fontpack-free: init at 1.11.1
Date: Wed, 01 Jul 2026 23:05:31 +0000
Message-ID: <537617.patch.be7ff5320456@nixpkgs.nixlore.dev>
In-Reply-To: <537617@nixpkgs.nixlore.dev>
References: <537617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537617/commits/be7ff532045690baa3514aa2779ce05750ed7113
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pretix/plugins/fontpack-free/package.nix  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix b/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix
new file mode 100644
index 000000000000..2c4b91cc706f
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pretix-fontpack-free";
+  version = "1.11.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-fontpack-free";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eeU8awLf/PSsLuAOobZhXVyQ3KM7jOEIz1ZLt4eDxzQ=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pretix_fontpackfree"
+  ];
+
+  meta = {
+    description = "Set of free fonts for pretix";
+    homepage = "https://github.com/pretix/pretix-fontpack-free";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
