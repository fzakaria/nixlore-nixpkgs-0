From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doit: modernize
Date: Thu, 21 May 2026 22:19:55 +0000
Message-ID: <522810.patch.2ae4f1e67dfd@nixpkgs.nixlore.dev>
In-Reply-To: <522810@nixpkgs.nixlore.dev>
References: <522810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522810/commits/2ae4f1e67dfd07909de7ad74d9dfd911a1fa8821
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doit/default.nix           | 104 +++++++++---------
 1 file changed, 50 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
index f44826346973..753a334bd5fe 100644
--- a/pkgs/development/python-modules/doit/default.nix
+++ b/pkgs/development/python-modules/doit/default.nix
@@ -10,74 +10,70 @@
   cloudpickle,
   pyinotify,
   macfsevents,
+  setuptools,
   toml,
   doit-py,
   pyflakes,
   configclass,
   mergedict,
-  setuptools,
 }:
 
-let
-  doit = buildPythonPackage rec {
-    pname = "doit";
-    version = "0.37.0";
-    pyproject = true;
+buildPythonPackage (finalAttrs: {
+  pname = "doit";
+  version = "0.37.0";
+  pyproject = true;
 
-    disabled = !isPy3k;
+  disabled = !isPy3k;
 
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-08cuDkao+h3avqj4MHYkAt7gkMrzPDDCKVrHAQ248Jw=";
-    };
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-08cuDkao+h3avqj4MHYkAt7gkMrzPDDCKVrHAQ248Jw=";
+  };
 
-    propagatedBuildInputs = [
-      cloudpickle
-      importlib-metadata
-      toml
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux pyinotify
-    ++ lib.optional stdenv.hostPlatform.isDarwin macfsevents;
+  build-system = [ setuptools ];
 
-    build-system = [
-      setuptools
-    ];
+  dependencies = [
+    cloudpickle
+    importlib-metadata
+    toml
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux pyinotify
+  ++ lib.optional stdenv.hostPlatform.isDarwin macfsevents;
 
-    nativeCheckInputs = [
-      configclass
-      doit-py
-      mergedict
-      mock
-      pyflakes
-      pytestCheckHook
-    ];
+  nativeCheckInputs = [
+    configclass
+    doit-py
+    mergedict
+    mock
+    pyflakes
+    pytestCheckHook
+  ];
 
-    # escape infinite recursion with doit-py
-    doCheck = false;
+  # escape infinite recursion with doit-py
+  doCheck = false;
 
-    passthru.tests = {
-      # hangs on darwin
-      check = doit.overridePythonAttrs (_: {
-        doCheck = !stdenv.hostPlatform.isDarwin;
-      });
-    };
+  passthru.tests = {
+    # hangs on darwin
+    check = finalAttrs.finalPackage.overridePythonAttrs (_: {
+      doCheck = !stdenv.hostPlatform.isDarwin;
+    });
+  };
 
-    pythonImportsCheck = [ "doit" ];
+  pythonImportsCheck = [ "doit" ];
 
-    meta = {
-      homepage = "https://pydoit.org/";
-      description = "Task management & automation tool";
-      mainProgram = "doit";
-      license = lib.licenses.mit;
-      longDescription = ''
-        doit is a modern open-source build-tool written in python
-        designed to be simple to use and flexible to deal with complex
-        work-flows. It is specially suitable for building and managing
-        custom work-flows where there is no out-of-the-box solution
-        available.
-      '';
-      maintainers = with lib.maintainers; [ pSub ];
-    };
+  meta = {
+    homepage = "https://pydoit.org/";
+    description = "Task management & automation tool";
+    changelog = "https://github.com/pydoit/doit/blob/${finalAttrs.version}/CHANGES";
+    mainProgram = "doit";
+    license = lib.licenses.mit;
+    longDescription = ''
+      doit is a modern open-source build-tool written in python
+      designed to be simple to use and flexible to deal with complex
+      work-flows. It is specially suitable for building and managing
+      custom work-flows where there is no out-of-the-box solution
+      available.
+    '';
+    maintainers = with lib.maintainers; [ pSub ];
   };
-in
-doit
+})
