From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famly-fetch: init at 0.3.0
Date: Fri, 17 Oct 2025 11:52:08 +0000
Message-ID: <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
In-Reply-To: <452904@nixpkgs.nixlore.dev>
References: <452904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452904/commits/c33b13959beaf55e4043c53d7b35c31255b022da
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famly-fetch/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fa/famly-fetch/package.nix

diff --git a/pkgs/by-name/fa/famly-fetch/package.nix b/pkgs/by-name/fa/famly-fetch/package.nix
new file mode 100644
index 000000000000..092e980d865f
--- /dev/null
+++ b/pkgs/by-name/fa/famly-fetch/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "famly-fetch";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jacobbunk";
+    repo = "famly-fetch";
+    tag = "v${version}";
+    hash = "sha256-Ua2g+YGzMHfMGZrOSKzeqdT/ppanZZWJHjrRxfwVDmE=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    importlib-resources
+    piexif
+  ];
+
+  pythonImportsCheck = [ "famly_fetch" ];
+
+  # No tests in the repository
+  doCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Fetch your (kid's) images from famly.co";
+    homepage = "https://github.com/jacobbunk/famly-fetch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tlvince ];
+    mainProgram = "famly-fetch";
+  };
+}
