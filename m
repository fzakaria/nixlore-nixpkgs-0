From: "epwv" <281472559+epwv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.davey: init at 0.1.7
Date: Wed, 14 Oct 2026 16:46:53 +0000
Message-ID: <574061.patch.b6a3bba4c305@nixpkgs.nixlore.dev>
In-Reply-To: <574061@nixpkgs.nixlore.dev>
References: <574061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574061/commits/b6a3bba4c305c41c7d389a686ba9e07b1fc787ca
X-GitHub-Login: owainxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/davey/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/davey/default.nix

diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
new file mode 100644
index 000000000000..f5c16267cf89
--- /dev/null
+++ b/pkgs/development/python-modules/davey/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "davey";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Daxoxrqhy/0QSLh1JtKckYT+t9gXX13CQd80jEMHqMA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-3xgP0lZ/dhPOnGIjuYdXROvJogtHBuqAmqEKMWQ8YYo=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "davey" ];
+
+  meta = {
+    description = "Implementation of Discord's audio and video end-to-end encryption (DAVE) protocol";
+    homepage = "https://github.com/Snazzah/davey";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ epwv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b6ce40ab38a..745b2638d445 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4162,6 +4162,8 @@ self: super: with self; {
 
   datrie = callPackage ../development/python-modules/datrie { };
 
+  davey = callPackage ../development/python-modules/davey { };
+
   dawg-python = callPackage ../development/python-modules/dawg-python { };
 
   dawg2-python = callPackage ../development/python-modules/dawg2-python { };
