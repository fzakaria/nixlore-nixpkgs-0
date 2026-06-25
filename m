From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.oauth-cli-kit: init at 0.1.3
Date: Thu, 25 Jun 2026 11:24:31 +0000
Message-ID: <535249.patch.0a290576b2f8@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/0a290576b2f847f85354b476bd6de280155ddc23
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oauth-cli-kit/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/oauth-cli-kit/default.nix

diff --git a/pkgs/development/python-modules/oauth-cli-kit/default.nix b/pkgs/development/python-modules/oauth-cli-kit/default.nix
new file mode 100644
index 000000000000..be256fb7357d
--- /dev/null
+++ b/pkgs/development/python-modules/oauth-cli-kit/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  hatch-vcs,
+  hatchling,
+  # Dependencies
+  httpx,
+  platformdirs,
+  # Optional dependencies
+  pytest,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "oauth-cli-kit";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pinhua33";
+    repo = "oauth-cli-kit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dJSiR/1fKvYbB8r7pU58vnDeREG/k1YmnhC5qEFtbo4=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    httpx
+    platformdirs
+  ];
+
+  optional-dependencies = {
+    dev = [
+      pytest
+    ];
+  };
+
+  # Tests
+  nativeCheckInputs = [ pytestCheckHook ];
+  enabledTestPaths = [
+    "tests/"
+  ];
+  pythonImportsCheck = [
+    "oauth_cli_kit"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A small, reusable OAuth 2.0 + PKCE helper focused on CLI apps";
+    homepage = "https://github.com/pinhua33/oauth-cli-kit";
+    changelog = "https://github.com/pinhua33/oauth-cli-kit/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc4ad4c320c5..c4e25af01175 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12450,6 +12450,8 @@ self: super: with self; {
 
   oathtool = callPackage ../development/python-modules/oathtool { };
 
+  oauth-cli-kit = callPackage ../development/python-modules/oauth-cli-kit { };
+
   oauth2-client = callPackage ../development/python-modules/oauth2-client { };
 
   oauth2client = callPackage ../development/python-modules/oauth2client { };
