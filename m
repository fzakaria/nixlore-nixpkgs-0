From: "jupblb" <git@kielbowi.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtasks-md: init at 0.0.11
Date: Tue, 01 Sep 2026 21:41:17 +0000
Message-ID: <558922.patch.4c83a10535eb@nixpkgs.nixlore.dev>
In-Reply-To: <558922@nixpkgs.nixlore.dev>
References: <558922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558922/commits/4c83a10535ebc073698f099b7fa2bd1744e0f483
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtasks-md/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtasks-md/package.nix

diff --git a/pkgs/by-name/gt/gtasks-md/package.nix b/pkgs/by-name/gt/gtasks-md/package.nix
new file mode 100644
index 000000000000..5b836e29e96c
--- /dev/null
+++ b/pkgs/by-name/gt/gtasks-md/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gtasks-md";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "gtasks-md";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nocNA+dF4dSn70OfoBjP+utwfBiNfnSrMARaqCl2fuw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    google-api-python-client
+    google-auth-httplib2
+    google-auth-oauthlib
+    markdown-it-py
+    mdformat
+    xdg
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "gtasks_md" ];
+
+  meta = {
+    description = "Manage Google Tasks using a Markdown document";
+    homepage = "https://github.com/google/gtasks-md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jupblb ];
+    mainProgram = "gtasks-md";
+  };
+})
