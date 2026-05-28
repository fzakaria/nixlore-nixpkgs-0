From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.slothy: init at 0.2.0
Date: Thu, 28 May 2026 10:14:52 +0000
Message-ID: <525159.patch.711735a851fd@nixpkgs.nixlore.dev>
In-Reply-To: <525159@nixpkgs.nixlore.dev>
References: <525159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525159/commits/711735a851fdf72bc1afbfaffb4bc6a346714d1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 774c5a22ff958daea273bbccf3ca2981ac620a56)
---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/slothy/default.nix         | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/slothy/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1f8bd70d5a00..2dc1fd8c93e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18248,6 +18248,12 @@
     githubId = 16974598;
     name = "Mike Playle";
   };
+  mkannwischer = {
+    email = "matthias@kannwischer.eu";
+    github = "mkannwischer";
+    githubId = 3984960;
+    name = "Matthias Kannwischer";
+  };
   mkez = {
     email = "matias+nix@zwinger.fi";
     github = "mk3z";
diff --git a/pkgs/development/python-modules/slothy/default.nix b/pkgs/development/python-modules/slothy/default.nix
new file mode 100644
index 000000000000..f3e9b53ede81
--- /dev/null
+++ b/pkgs/development/python-modules/slothy/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  gcc,
+  llvm,
+  ortools,
+  sympy,
+  unicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "slothy";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "slothy-optimizer";
+    repo = "slothy";
+    tag = version;
+    hash = "sha256-1seD/wqAyEcv5HJFO8j53ARd64fddGropA6xk0dq2yk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ortools
+    sympy
+    unicorn
+  ];
+
+  # slothy shells out to `gcc` and the llvm binutils at runtime; extend
+  # PATH at import time so the library works in a plain withPackages env.
+  postPatch = ''
+      substituteInPlace slothy/__init__.py \
+        --replace-fail 'from slothy.core.slothy import Slothy' \
+          'import os
+    os.environ["PATH"] = "${
+      lib.makeBinPath [
+        gcc
+        llvm
+      ]
+    }" + os.pathsep + os.environ.get("PATH", "")
+    from slothy.core.slothy import Slothy'
+  '';
+
+  pythonRelaxDeps = true;
+
+  pythonImportsCheck = [ "slothy" ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    python3 test.py --silent --tests aarch64_simple0_a55
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Assembly superoptimization via constraint solving";
+    homepage = "https://slothy-optimizer.github.io/slothy";
+    changelog = "https://github.com/slothy-optimizer/slothy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mkannwischer ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 294f4cab214c..1af5ff128e2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18124,6 +18124,8 @@ self: super: with self; {
 
   slob = callPackage ../development/python-modules/slob { };
 
+  slothy = callPackage ../development/python-modules/slothy { };
+
   slovnet = callPackage ../development/python-modules/slovnet { };
 
   slowapi = callPackage ../development/python-modules/slowapi { };
