From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subcat: init at 1.4.0-unstable-2025-05-13
Date: Sun, 07 Dec 2025 18:35:59 +0000
Message-ID: <468750.patch.41f3590b9824@nixpkgs.nixlore.dev>
In-Reply-To: <468750@nixpkgs.nixlore.dev>
References: <468750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468750/commits/41f3590b9824f36123126644eaa2eca7e30badfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subdomain discovery tool

https://github.com/duty1g/subcat
---
 pkgs/by-name/su/subcat/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/su/subcat/package.nix

diff --git a/pkgs/by-name/su/subcat/package.nix b/pkgs/by-name/su/subcat/package.nix
new file mode 100644
index 000000000000..ccc7a8c00338
--- /dev/null
+++ b/pkgs/by-name/su/subcat/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "subcat";
+  version = "1.4.0-unstable-2025-05-13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "duty1g";
+    repo = "subcat";
+    rev = "1b3d015b064f244bfbc05114e4d30ab17861fb46";
+    hash = "sha256-Jft+3ZM9+luvRwO/pL3iTYkz+322TQ/HTD38MttJjQU=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    pyyaml
+    requests
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "subcat" ];
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Subdomain discovery tool";
+    homepage = "https://github.com/duty1g/subcat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "subcat";
+  };
+}
