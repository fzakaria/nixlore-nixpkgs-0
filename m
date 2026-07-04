From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.oauth-cli-kit: init at 0.1.6
Date: Sat, 04 Jul 2026 22:47:26 +0000
Message-ID: <538524.patch.66c801d03e55@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524/commits/66c801d03e55ed6931382d4097a9aa8d227d9332
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of nanobot (HKUDS/nanobot): OAuth 2.0 + PKCE helpers for
CLI logins.

Assisted-by: omp (zai/glm-5.3-flash)
---
 .../python-modules/oauth-cli-kit/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/oauth-cli-kit/default.nix

diff --git a/pkgs/development/python-modules/oauth-cli-kit/default.nix b/pkgs/development/python-modules/oauth-cli-kit/default.nix
new file mode 100644
index 000000000000..74d1e9db9fac
--- /dev/null
+++ b/pkgs/development/python-modules/oauth-cli-kit/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  httpx,
+  lib,
+  platformdirs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "oauth-cli-kit";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pinhua33";
+    repo = "oauth-cli-kit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q/42oWwhc/GX2VRVGV+8dLQ6LgjBIKmh45ZHiW0KL5A=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    httpx
+    platformdirs
+  ];
+
+  pythonImportsCheck = [ "oauth_cli_kit" ];
+
+  meta = {
+    description = "Reusable OAuth 2.0 + PKCE helpers for CLI applications";
+    homepage = "https://github.com/pinhua33/oauth-cli-kit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gdifolco ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..e3ded4f5c492 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12596,6 +12596,8 @@ self: super: with self; {
 
   oathtool = callPackage ../development/python-modules/oathtool { };
 
+  oauth-cli-kit = callPackage ../development/python-modules/oauth-cli-kit { };
+
   oauth2-client = callPackage ../development/python-modules/oauth2-client { };
 
   oauth2client = callPackage ../development/python-modules/oauth2client { };
