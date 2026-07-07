From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.bodhi-client: init at 26.4.0
Date: Tue, 07 Jul 2026 07:59:25 +0000
Message-ID: <539188.patch.99d0940fdd98@nixpkgs.nixlore.dev>
In-Reply-To: <539188@nixpkgs.nixlore.dev>
References: <539188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539188/commits/99d0940fdd98013053be4cf37088f490469e84c0
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bodhi-client/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/bodhi-client/default.nix

diff --git a/pkgs/development/python-modules/bodhi-client/default.nix b/pkgs/development/python-modules/bodhi-client/default.nix
new file mode 100644
index 000000000000..b9221c0d7ab7
--- /dev/null
+++ b/pkgs/development/python-modules/bodhi-client/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  authlib,
+  click,
+  koji,
+  munch,
+  requests,
+  requests-kerberos,
+}:
+
+buildPythonPackage rec {
+  pname = "bodhi-client";
+  version = "26.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "bodhi_client";
+    inherit version;
+    hash = "sha256-PhC+t3P+9cRbi+ROAWlEvUhjenlKJ+yBorYp4Wz1OxE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    authlib
+    click
+    koji
+    munch
+    requests
+    requests-kerberos
+  ];
+
+  pythonImportsCheck = [ "bodhi.client" ];
+
+  meta = {
+    description = "Command line client for Bodhi, Fedora's update gating system";
+    homepage = "https://github.com/fedora-infra/bodhi";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "bodhi";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ac3053e184a..1c08fd2d6a8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2613,6 +2613,8 @@ self: super: with self; {
 
   boa-api = callPackage ../development/python-modules/boa-api { };
 
+  bodhi-client = callPackage ../development/python-modules/bodhi-client { };
+
   boilerpy3 = callPackage ../development/python-modules/boilerpy3 { };
 
   bokeh = callPackage ../development/python-modules/bokeh { };
