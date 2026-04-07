From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] motioneye: init at 0.43.1
Date: Tue, 07 Apr 2026 20:45:09 +0000
Message-ID: <507719.patch.9c751560c9d9@nixpkgs.nixlore.dev>
In-Reply-To: <507719@nixpkgs.nixlore.dev>
References: <507719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507719/commits/9c751560c9d9ad81dca094fd03d32d381588cf27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit faa5144a470d4a2ce8b6cc905cec89220e6ffde3)
---
 pkgs/by-name/mo/motioneye/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mo/motioneye/package.nix

diff --git a/pkgs/by-name/mo/motioneye/package.nix b/pkgs/by-name/mo/motioneye/package.nix
new file mode 100644
index 000000000000..7a5ee72311ef
--- /dev/null
+++ b/pkgs/by-name/mo/motioneye/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "motioneye";
+  version = "0.43.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "motioneye-project";
+    repo = "motioneye";
+    tag = version;
+    hash = "sha256-ckOgYmOP5irjNutcC3FMZPBexn/CldG0UtFZ+tPYNJ4=";
+  };
+
+  patches = [
+    # fix pytest
+    # https://github.com/motioneye-project/motioneye/pull/3271
+    (fetchpatch {
+      url = "https://github.com/motioneye-project/motioneye/commit/41c0727e2872af1b758743c41b529e76dcac6f84.patch";
+      hash = "sha256-0zDveoAN1T0SuCob0U/9GEGTh7pj2CXH/j4YrjO0VE0=";
+      includes = [ "conftest.py" ];
+    })
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    babel
+    boto3
+    jinja2
+    pillow
+    pycurl
+    tornado
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "motioneye"
+  ];
+
+  meta = {
+    description = "Web frontend for the motion daemon";
+    homepage = "https://github.com/motioneye-project/motioneye";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+}
