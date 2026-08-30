From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-exporter: init at 0.23.0
Date: Sun, 30 Aug 2026 14:08:36 +0000
Message-ID: <558051.patch.e4570650140b@nixpkgs.nixlore.dev>
In-Reply-To: <558051@nixpkgs.nixlore.dev>
References: <558051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558051/commits/e4570650140b1bf09c2d7531d43541b5f126ffa0
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../starlette-exporter/default.nix            | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlette-exporter/default.nix

diff --git a/pkgs/development/python-modules/starlette-exporter/default.nix b/pkgs/development/python-modules/starlette-exporter/default.nix
new file mode 100644
index 000000000000..769407fa97eb
--- /dev/null
+++ b/pkgs/development/python-modules/starlette-exporter/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  prometheus-client,
+  starlette,
+  pytestCheckHook,
+  httpx2,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "starlette-exporter";
+  version = "0.23.0";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "stephenhillier";
+    repo = "starlette_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OfuiOBpyLQoiwTx/pz3md8dmbqo9vohkcXvudcZrk2U=";
+  };
+
+  dependencies = [
+    starlette
+    prometheus-client
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    httpx2
+  ];
+
+  build-system = [ setuptools ];
+
+  pythonInputCheck = [ "starlette_exporter" ];
+  meta = {
+    description = "Prometheus metrics exporter for Starlette applications";
+    homepage = "https://github.com/stephenhillier/starlette_exporter";
+    changelog = "https://github.com/stephenhillier/starlette_exporter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..bbc6ea9937b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19863,6 +19863,8 @@ self: super: with self; {
 
   starlette-context = callPackage ../development/python-modules/starlette-context { };
 
+  starlette-exporter = callPackage ../development/python-modules/starlette-exporter { };
+
   starlette-wtf = callPackage ../development/python-modules/starlette-wtf { };
 
   starline = callPackage ../development/python-modules/starline { };
