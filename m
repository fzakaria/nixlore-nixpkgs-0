From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.drf-generators: init at 0.5.0
Date: Tue, 17 Feb 2026 11:57:09 +0000
Message-ID: <491371.patch.ac49d61cec4e@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/ac49d61cec4e44911fa23c34ad6c6b2140d9dfad
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-generators/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/drf-generators/default.nix

diff --git a/pkgs/development/python-modules/drf-generators/default.nix b/pkgs/development/python-modules/drf-generators/default.nix
new file mode 100644
index 000000000000..27e314d43608
--- /dev/null
+++ b/pkgs/development/python-modules/drf-generators/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  django,
+  django-rest-framework,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "drf-generators";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brobin";
+    repo = "drf-generators";
+    tag = version;
+    hash = "sha256-8FAoFd0UYIMkc4YgP16HeGP0XSlCgT7qc/zbn4UVtrk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    django-rest-framework
+  ];
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+    python manage.py test
+    popd
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate Views, Serializers, and Urls for your Django Rest Framework application";
+    homepage = "https://github.com/Brobin/drf-generators";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/Brobin/drf-generators/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8fb64e647f..c274e08ace7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4636,6 +4636,8 @@ self: super: with self; {
 
   drf-flex-fields = callPackage ../development/python-modules/drf-flex-fields { };
 
+  drf-generators = callPackage ../development/python-modules/drf-generators { };
+
   drf-jwt = callPackage ../development/python-modules/drf-jwt { };
 
   drf-nested-routers = callPackage ../development/python-modules/drf-nested-routers { };
