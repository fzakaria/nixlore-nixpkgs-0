From: "elvan.bilsel" <elvan.bilsel@turksat.com.tr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sangfor-scp: init at 0.4.5
Date: Thu, 22 Oct 2026 17:52:58 +0000
Message-ID: <577475.patch.f2dedb485743@nixpkgs.nixlore.dev>
In-Reply-To: <577475@nixpkgs.nixlore.dev>
References: <577475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577475/commits/f2dedb4857438b26f8c4044828623b2e2985e6f6
X-GitHub-Login: erelbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/sangfor-scp/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/sangfor-scp/default.nix

diff --git a/pkgs/development/python-modules/sangfor-scp/default.nix b/pkgs/development/python-modules/sangfor-scp/default.nix
new file mode 100644
index 000000000000..9586428d51eb
--- /dev/null
+++ b/pkgs/development/python-modules/sangfor-scp/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pycryptodome,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sangfor-scp";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "erelbi";
+    repo = "sangfor-scp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jq/BGahQM9r0HX0u9DnswJMsu5wCg/s3kP/9O8aoMGg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    urllib3
+  ];
+
+  optional-dependencies = {
+    token-auth = [ pycryptodome ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.token-auth;
+
+  enabledTestPaths = [ "tests" ];
+
+  pythonImportsCheck = [ "sangfor_scp" ];
+
+  meta = {
+    description = "Python client for the Sangfor Cloud Platform (SCP) Open-API";
+    homepage = "https://github.com/erelbi/sangfor-scp";
+    changelog = "https://github.com/erelbi/sangfor-scp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ erelbi ];
+    mainProgram = "scp-health";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63ce70b052bb..0f582da0da6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18664,6 +18664,8 @@ self: super: with self; {
 
   saneyaml = callPackage ../development/python-modules/saneyaml { };
 
+  sangfor-scp = callPackage ../development/python-modules/sangfor-scp { };
+
   sanic = callPackage ../development/python-modules/sanic {
     # Don't pass any `sanic` to avoid dependency loops.  `sanic-testing`
     # has special logic to disable tests when this is the case.
