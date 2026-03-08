From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnldorker: init at 4.1
Date: Sun, 08 Mar 2026 09:23:08 +0000
Message-ID: <497846.patch.3b60e6e630cd@nixpkgs.nixlore.dev>
In-Reply-To: <497846@nixpkgs.nixlore.dev>
References: <497846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497846/commits/3b60e6e630cd83c34b33a56782e24eaeeafeda51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gather results of dorks across a number of search engines

https://github.com/xnl-h4ck3r/xnldorker
---
 pkgs/by-name/xn/xnldorker/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/xn/xnldorker/package.nix

diff --git a/pkgs/by-name/xn/xnldorker/package.nix b/pkgs/by-name/xn/xnldorker/package.nix
new file mode 100644
index 000000000000..44666da707b1
--- /dev/null
+++ b/pkgs/by-name/xn/xnldorker/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "xnldorker";
+  version = "4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xnl-h4ck3r";
+    repo = "xnldorker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k0nTY3n5g7cNsVVWDcdFpCjQVJCErPp/21iz2R/TTGs=";
+  };
+
+  pythonRemoveDeps = [
+    # https://github.com/xnl-h4ck3r/xnldorker/pull/11
+    "asyncio"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    playwright
+    pyyaml
+    requests
+    termcolor
+    tldextract
+    urllib3
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "xnldorker" ];
+
+  meta = {
+    description = "Gather results of dorks across a number of search engines";
+    homepage = "https://github.com/xnl-h4ck3r/xnldorker";
+    changelog = "https://github.com/xnl-h4ck3r/xnldorker/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    # https://github.com/xnl-h4ck3r/xnldorker/issues/10
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "xnldorker";
+  };
+})
