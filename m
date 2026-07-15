From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhpapi: init at 1.0.10
Date: Wed, 15 Jul 2026 12:46:22 +0000
Message-ID: <542228.patch.fb4fb00531b4@nixpkgs.nixlore.dev>
In-Reply-To: <542228@nixpkgs.nixlore.dev>
References: <542228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542228/commits/fb4fb00531b48f524380972cb4515b4bff588c7c
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/stephan192/lhpapi
---
 .../python-modules/lhpapi/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/lhpapi/default.nix

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
new file mode 100644
index 000000000000..04cde62792f9
--- /dev/null
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  beautifulsoup4,
+  lxml,
+  hatchling,
+  requests,
+  tzdata,
+  buildPythonPackage,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "lhpapi";
+  version = "1.0.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stephan192";
+    repo = "lhpapi";
+    tag = "v${version}";
+    hash = "sha256-Q9X1STaWWbWWy8wmCQ3Cx+z19+X3EcGl0u/Mmc49rAM=";
+  };
+
+  dependencies = [
+    beautifulsoup4
+    lxml
+    requests
+    tzdata
+  ];
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "lhpapi" ];
+
+  meta = {
+    description = "API to retrieve data from the Länderübergreifendes Hochwasser Portal (LHP)";
+    homepage = "https://github.com/stephan192/lhpapi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _9R ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a951003c2f95..1c023e45f38c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9178,6 +9178,8 @@ self: super: with self; {
 
   lhapdf = toPythonModule (pkgs.lhapdf.override { python3 = python; });
 
+  lhpapi = callPackage ../development/python-modules/lhpapi { };
+
   lib4package = callPackage ../development/python-modules/lib4package { };
 
   lib4sbom = callPackage ../development/python-modules/lib4sbom { };
