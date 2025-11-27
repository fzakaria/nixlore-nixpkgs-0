From: "dunderrrrrr" <emil.bjorkroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:10:07 +0000
Message-ID: <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
In-Reply-To: <465708@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708/commits/ab246daf4616c2f09d73a9df66ade7554f9b0ed5
X-GitHub-Login: dunderrrrrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htpy/default.nix           | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/htpy/default.nix

diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
new file mode 100644
index 000000000000..fcc037f00867
--- /dev/null
+++ b/pkgs/development/python-modules/htpy/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  markupsafe,
+  pytestCheckHook,
+  django,
+  flask,
+  starlette,
+  httpx,
+  black,
+  ruff,
+  markdown,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "htpy";
+  version = "25.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pelme";
+    repo = "htpy";
+    tag = version;
+    hash = "sha256-s26I+eMue49+pIHe3dHnxMLJ/oGvs1ERZtcCR65Z8Is=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    markupsafe
+  ]
+  ++ lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django
+    flask
+    starlette
+    httpx
+    black
+    ruff
+    markdown
+  ];
+
+  pythonImportsCheck = [ "htpy" ];
+
+  meta = {
+    mainProgram = "html2htpy";
+    description = "Generate HTML in Python without a template language";
+    license = lib.licenses.mit;
+    homepage = "https://htpy.dev";
+    maintainers = with lib.maintainers; [ dunderrrrrr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e032634101cd..d37c219ad650 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6921,6 +6921,8 @@ self: super: with self; {
 
   htmltools = callPackage ../development/python-modules/htmltools { };
 
+  htpy = callPackage ../development/python-modules/htpy { };
+
   htseq = callPackage ../development/python-modules/htseq { };
 
   httmock = callPackage ../development/python-modules/httmock { };
