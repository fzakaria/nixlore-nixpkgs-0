From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastapi-versionizer: init at 4.0.3
Date: Fri, 23 Jan 2026 15:49:50 +0000
Message-ID: <483105.patch.d6ea7dd27ff5@nixpkgs.nixlore.dev>
In-Reply-To: <483105@nixpkgs.nixlore.dev>
References: <483105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483105/commits/d6ea7dd27ff50fdf6a4294f9bc92bbab4f3ec182
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fastapi-versionizer/default.nix           | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-versionizer/default.nix

diff --git a/pkgs/development/python-modules/fastapi-versionizer/default.nix b/pkgs/development/python-modules/fastapi-versionizer/default.nix
new file mode 100644
index 000000000000..b04648edd38b
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-versionizer/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  fastapi,
+  natsort,
+
+  # test dependencies
+  httpx,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-versionizer";
+  version = "4.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "alexschimpf";
+    repo = "fastapi-versionizer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kj7tjy8TDV9MYhqJdVUBRohkIsYoqbQX5qnnkNBJPig=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastapi
+    natsort
+  ];
+
+  pythonImportsCheck = [
+    "fastapi_versionizer"
+    "fastapi_versionizer.versionizer"
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/alexschimpf/fastapi-versionizer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "API versionizer for FastAPI web applications";
+    downloadPage = "https://github.com/alexschimpf/fastapi-versionizer/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/alexschimpf/fastapi-versionizer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..1209b298166d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5272,6 +5272,8 @@ self: super: with self; {
 
   fastapi-sso = callPackage ../development/python-modules/fastapi-sso { };
 
+  fastapi-versionizer = callPackage ../development/python-modules/fastapi-versionizer { };
+
   fastavro = callPackage ../development/python-modules/fastavro { };
 
   fastbencode = callPackage ../development/python-modules/fastbencode { };
