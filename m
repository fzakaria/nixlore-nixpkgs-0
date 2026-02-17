From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.django-ranged-fileresponse: init at 0.1.2
Date: Tue, 17 Feb 2026 11:57:05 +0000
Message-ID: <491371.patch.9e2a5e79e54e@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/9e2a5e79e54e2e02afd9b5384f0b7d8320dfad63
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-ranged-fileresponse/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ranged-fileresponse/default.nix

diff --git a/pkgs/development/python-modules/django-ranged-fileresponse/default.nix b/pkgs/development/python-modules/django-ranged-fileresponse/default.nix
new file mode 100644
index 000000000000..efa47764b79d
--- /dev/null
+++ b/pkgs/development/python-modules/django-ranged-fileresponse/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pytest,
+  pytest-cov,
+  pytest-flake8,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "django-ranged-fileresponse";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wearespindle";
+    repo = "django-ranged-fileresponse";
+    tag = version;
+    hash = "sha256-X27TXH22Lra8LpT6/Tfxt8FJKJZvs4N6938GyrQWJXU=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    py.test --cov=ranged_fileresponse --cov-report term-missing --flake8 -vvv
+
+    runHook postCheck
+  '';
+
+  nativeCheckInputs = [
+    django
+    pytest
+    pytest-cov
+    pytest-flake8
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modified Django FileResponse that adds Content-Range headers";
+    homepage = "https://github.com/wearespindle/django-ranged-fileresponse";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c868c4b44762..e0296ed0cc1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4289,6 +4289,10 @@ self: super: with self; {
 
   django-q2 = callPackage ../development/python-modules/django-q2 { };
 
+  django-ranged-fileresponse =
+    callPackage ../development/python-modules/django-ranged-fileresponse
+      { };
+
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
 
   django-raster = callPackage ../development/python-modules/django-raster { };
