From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] isso: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:02 +0000
Message-ID: <486114.patch.dec64f6606ad@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/dec64f6606adb2d39553c25efd1b3b9e3b555958
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/is/isso/package.nix | 80 +++++++++++++++++++++++++++++++
 pkgs/servers/isso/default.nix    | 82 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 --
 3 files changed, 80 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/is/isso/package.nix
 delete mode 100644 pkgs/servers/isso/default.nix

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
new file mode 100644
index 000000000000..2b1959ae6203
--- /dev/null
+++ b/pkgs/by-name/is/isso/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nixosTests,
+  fetchNpmDeps,
+  nodejs_20,
+  npmHooks,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "isso";
+  version = "0.13.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "posativ";
+    repo = "isso";
+    tag = finalAttrs.version;
+    hash = "sha256-kZNf7Rlb1DZtQe4dK1B283OkzQQcCX+pbvZzfL65gsA=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-RBpuhFI0hdi8bB48Pks9Ac/UdcQ/DJw+WFnNj5f7IYE=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postPatch = ''
+    # Remove when https://github.com/posativ/isso/pull/973 is available.
+    substituteInPlace isso/tests/test_comments.py \
+      --replace "self.client.delete_cookie('localhost.local', '1')" "self.client.delete_cookie(key='1', domain='localhost')"
+  '';
+
+  propagatedBuildInputs = with python3Packages; [
+    itsdangerous
+    jinja2
+    misaka
+    html5lib
+    werkzeug
+    bleach
+    flask-caching
+  ];
+
+  nativeBuildInputs = [
+    python3Packages.cffi
+    python3Packages.sphinxHook
+    python3Packages.sphinx
+    nodejs_20
+    npmHooks.npmConfigHook
+  ];
+
+  NODE_PATH = "$npmDeps";
+
+  preBuild = ''
+    ln -s ${finalAttrs.npmDeps}/node_modules ./node_modules
+    export PATH="${finalAttrs.npmDeps}/bin:$PATH"
+
+    make js
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-cov-stub
+  ];
+
+  passthru.tests = { inherit (nixosTests) isso; };
+
+  meta = {
+    description = "Commenting server similar to Disqus";
+    mainProgram = "isso";
+    homepage = "https://posativ.org/isso/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})
diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
deleted file mode 100644
index e92390f8c982..000000000000
--- a/pkgs/servers/isso/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  nodejs,
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  nixosTests,
-  fetchNpmDeps,
-  npmHooks,
-}:
-
-with python3Packages;
-
-buildPythonApplication rec {
-  pname = "isso";
-  version = "0.13.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "posativ";
-    repo = "isso";
-    tag = version;
-    sha256 = "sha256-kZNf7Rlb1DZtQe4dK1B283OkzQQcCX+pbvZzfL65gsA=";
-  };
-
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    hash = "sha256-RBpuhFI0hdi8bB48Pks9Ac/UdcQ/DJw+WFnNj5f7IYE=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  postPatch = ''
-    # Remove when https://github.com/posativ/isso/pull/973 is available.
-    substituteInPlace isso/tests/test_comments.py \
-      --replace "self.client.delete_cookie('localhost.local', '1')" "self.client.delete_cookie(key='1', domain='localhost')"
-  '';
-
-  propagatedBuildInputs = [
-    itsdangerous
-    jinja2
-    misaka
-    html5lib
-    werkzeug
-    bleach
-    flask-caching
-  ];
-
-  nativeBuildInputs = [
-    cffi
-    sphinxHook
-    sphinx
-    nodejs
-    npmHooks.npmConfigHook
-  ];
-
-  NODE_PATH = "$npmDeps";
-
-  preBuild = ''
-    ln -s ${npmDeps}/node_modules ./node_modules
-    export PATH="${npmDeps}/bin:$PATH"
-
-    make js
-  '';
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  passthru.tests = { inherit (nixosTests) isso; };
-
-  meta = {
-    description = "Commenting server similar to Disqus";
-    mainProgram = "isso";
-    homepage = "https://posativ.org/isso/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4b94e82b2b9..e55129ed95ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6734,10 +6734,6 @@ with pkgs;
     '';
   });
 
-  isso = callPackage ../servers/isso {
-    nodejs = nodejs_20;
-  };
-
   itk_5_2 = callPackage ../development/libraries/itk/5.2.x.nix {
     enableRtk = false;
   };
