From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python3Packages.drf-dynamic-fields: init at 0.4.0
Date: Tue, 17 Feb 2026 11:57:08 +0000
Message-ID: <491371.patch.6814558b9291@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/6814558b92916db33ae9206762fe7b22d87f0126
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-dynamic-fields/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/drf-dynamic-fields/default.nix

diff --git a/pkgs/development/python-modules/drf-dynamic-fields/default.nix b/pkgs/development/python-modules/drf-dynamic-fields/default.nix
new file mode 100644
index 000000000000..8c9f1a5eb46e
--- /dev/null
+++ b/pkgs/development/python-modules/drf-dynamic-fields/default.nix
@@ -0,0 +1,42 @@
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
+  pname = "drf_dynamic_fields";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dbrgn";
+    repo = "drf-dynamic-fields";
+    tag = "v${version}";
+    hash = "sha256-TD6NNiJ9kZJgtSjnKrXnWvmeXBcR10776Hh4JzECLY8=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    django
+    django-rest-framework
+  ];
+
+  checkPhase = ''
+    python runtests.py
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dynamically select only a subset of fields per DRF resource";
+    homepage = "https://github.com/dbrgn/drf-dynamic-fields";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe5d1898366c..5a8fb64e647f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4630,6 +4630,8 @@ self: super: with self; {
 
   dremel3dpy = callPackage ../development/python-modules/dremel3dpy { };
 
+  drf-dynamic-fields = callPackage ../development/python-modules/drf-dynamic-fields { };
+
   drf-extra-fields = callPackage ../development/python-modules/drf-extra-fields { };
 
   drf-flex-fields = callPackage ../development/python-modules/drf-flex-fields { };
