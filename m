From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.artemis-client: init at 0-unstable-2026-09-11
Date: Tue, 29 Sep 2026 10:22:24 +0000
Message-ID: <568205.patch.1cd472997e1a@nixpkgs.nixlore.dev>
In-Reply-To: <568205@nixpkgs.nixlore.dev>
References: <568205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568205/commits/1cd472997e1ac1acdef1415e09720288f5f42d91
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/artemis-client/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/artemis-client/default.nix

diff --git a/pkgs/development/python-modules/artemis-client/default.nix b/pkgs/development/python-modules/artemis-client/default.nix
new file mode 100644
index 000000000000..b76b8b4f435d
--- /dev/null
+++ b/pkgs/development/python-modules/artemis-client/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "artemis-client";
+  version = "0-unstable-2026-09-11";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "artemis";
+    rev = "371aa6df56880643da57b30da936e9812fb0ec66";
+    hash = "sha256-+zigHvrvAq8kjCMCxg+q87n0/SLC4jDP6BevuRbIx/g=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/artemis-client";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "artemis_client" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Zero-runtime-dependency Python client for a remote Artemis host";
+    homepage = "https://github.com/google/artemis/tree/main/packages/artemis-client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..3d08d23bdf40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1351,6 +1351,8 @@ self: super: with self; {
 
   art = callPackage ../development/python-modules/art { };
 
+  artemis-client = callPackage ../development/python-modules/artemis-client { };
+
   arviz = callPackage ../development/python-modules/arviz { };
 
   arviz-base = callPackage ../development/python-modules/arviz-base { };
