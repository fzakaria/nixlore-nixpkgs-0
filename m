From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-cherry-pick: init at 1.2.0
Date: Thu, 09 Apr 2026 08:34:55 +0000
Message-ID: <508246.patch.8461ba803c35@nixpkgs.nixlore.dev>
In-Reply-To: <508246@nixpkgs.nixlore.dev>
References: <508246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508246/commits/8461ba803c35455870818df739075cfa997bc5fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4a2d20aa1ab1721d9f2933a935787b8e74e2309)
---
 pkgs/by-name/gh/gh-cherry-pick/package.nix | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-cherry-pick/package.nix

diff --git a/pkgs/by-name/gh/gh-cherry-pick/package.nix b/pkgs/by-name/gh/gh-cherry-pick/package.nix
new file mode 100644
index 000000000000..a85b93ce8d4e
--- /dev/null
+++ b/pkgs/by-name/gh/gh-cherry-pick/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gh-cherry-pick";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PerchunPak";
+    repo = "gh-cherry-pick";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EiXWgiCV99k3810nCWA+AnlLjG8VKRCPnns9KtfGxqY=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  pythonRelaxDeps = [
+    "attrs"
+    "trio"
+  ];
+
+  dependencies = with python3Packages; [
+    attrs
+    cyclopts
+    httpx
+    loguru
+    trio
+    typing-extensions
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest
+    pytest-cov-stub
+    pytest-mock
+    pytest-trio
+  ];
+
+  pythonImportsCheck = [ "gh_cherry_pick" ];
+
+  meta = {
+    description = "Cherry-pick commits across GitHub repositories using only the GitHub API";
+    homepage = "https://github.com/PerchunPak/gh-cherry-pick";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.PerchunPak ];
+    mainProgram = "gh-cherry-pick";
+  };
+})
