From: "IceDBorn" <git.outsider841@simplelogin.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencart-mcp: init at 0.4.1
Date: Tue, 12 May 2026 13:51:53 +0000
Message-ID: <519437.patch.27038d5c99ad@nixpkgs.nixlore.dev>
In-Reply-To: <519437@nixpkgs.nixlore.dev>
References: <519437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519437/commits/27038d5c99ad84031be1703ba620932799e24d9a
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencart-mcp/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/op/opencart-mcp/package.nix

diff --git a/pkgs/by-name/op/opencart-mcp/package.nix b/pkgs/by-name/op/opencart-mcp/package.nix
new file mode 100644
index 000000000000..11eadbd908df
--- /dev/null
+++ b/pkgs/by-name/op/opencart-mcp/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  ...
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "opencart-mcp";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "chrisbray85";
+    repo = "opencart-mcp";
+    tag = "v${version}";
+    sha256 = "sha256-6ur+jla1w8a9T5Y64tld77c6PWK/s21mVkmNkFDCWnw=";
+  };
+
+  format = "pyproject";
+  nativeBuildInputs = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = with python3Packages; [
+    fastmcp
+    paramiko
+    python-dotenv
+  ];
+
+  meta = {
+    description = "MCP server for OpenCart.";
+    homepage = "https://github.com/chrisbray85/opencart-mcp";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.icedborn ];
+  };
+}
