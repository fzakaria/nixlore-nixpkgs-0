From: "demic" <59309595+demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gephipy: init at 0.0.2
Date: Fri, 20 Mar 2026 19:00:57 +0000
Message-ID: <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
In-Reply-To: <501711@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711/commits/7d3d9514ffeabb6a020a90be09c3484cb2c997d4
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gephipy/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/gephipy/default.nix

diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix
new file mode 100644
index 000000000000..e39e539fa6f7
--- /dev/null
+++ b/pkgs/development/python-modules/gephipy/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+
+  fetchPypi,
+
+  jdk21_headless,
+  poetry-core,
+
+  jpype1,
+  networkx,
+}:
+let
+  gephi-toolkit = pkgs.fetchMavenArtifact {
+    groupId = "org.gephi";
+    artifactId = "gephi-toolkit";
+    version = "0.10.1";
+    classifier = "all";
+    hash = "sha256-Pk9f1sfR11weC/vq5CzFih0irnxdeTpJjmxYQvIr8Cc=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "gephipy";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+
+    hash = "sha256-r3hHcDEX17SNr9l4m9oEVXAky03wSGAbEznV6rPEMf0=";
+  };
+
+  build-system = [ poetry-core ];
+
+  buildInputs = [
+    jdk21_headless
+  ];
+
+  dependencies = [
+    networkx
+    jpype1
+  ];
+
+  # Sdist on pypi doesn't include test/ folder. Therefore, I can't run tests.
+  # nativeCheckInputs = [ pytestCheckHook ];
+  # enabledTestPaths = [
+  #   "test/"
+  # ];
+
+  pythonImportsCheck = [ "gephipy" ];
+
+  # during first use, they download the gephi .jar. applying a patch that links to the nix store
+  postPatch = ''
+    substituteInPlace gephipy/gephipy.py --replace-fail "jvm.start()" 'jvm.start(gephi_jar_path="${gephi-toolkit.passthru.jar}")'
+  '';
+
+  meta = {
+    description = "Wrapper of Gephi toolkit for Python";
+    homepage = "https://github.com/gephi/gephipy/";
+    maintainers = with lib.maintainers; [ demic-dev ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e707fbef7e0e..caf637d67e9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6152,6 +6152,8 @@ self: super: with self; {
     pkgs.gepetto-viewer-corba.override { python3Packages = self; }
   );
 
+  gephipy = callPackage ../development/python-modules/gephipy { };
+
   gerbonara = callPackage ../development/python-modules/gerbonara { };
 
   get-video-properties = callPackage ../development/python-modules/get-video-properties { };
