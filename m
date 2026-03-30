From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.odfdo: init at 3.22.3
Date: Mon, 30 Mar 2026 10:31:28 +0000
Message-ID: <504955.patch.ca1a2dfd55d9@nixpkgs.nixlore.dev>
In-Reply-To: <504955@nixpkgs.nixlore.dev>
References: <504955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504955/commits/ca1a2dfd55d92dfe546248ef08e439426062415f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../python-modules/odfdo/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/odfdo/default.nix

diff --git a/pkgs/development/python-modules/odfdo/default.nix b/pkgs/development/python-modules/odfdo/default.nix
new file mode 100644
index 000000000000..288c83a37f63
--- /dev/null
+++ b/pkgs/development/python-modules/odfdo/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  lxml,
+  pillow,
+  uv-build,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "odfdo";
+  version = "3.22.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jdum";
+    repo = "odfdo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1cOi7aAJ8jWjLuQbhd7aK5s2rJ5IvkTLIl9atKmXKMU=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ lxml ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pillow
+  ];
+
+  meta = {
+    description = "OpenDocument Format (ODF, ISO/IEC 26300) library for Python";
+    homepage = "https://github.com/jdum/odfdo";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f1694ede0a..afba0799f594 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11349,6 +11349,8 @@ self: super: with self; {
 
   oddsprout = callPackage ../development/python-modules/oddsprout { };
 
+  odfdo = callPackage ../development/python-modules/odfdo { };
+
   odfpy = callPackage ../development/python-modules/odfpy { };
 
   odp-amsterdam = callPackage ../development/python-modules/odp-amsterdam { };
