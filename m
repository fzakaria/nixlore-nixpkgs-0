From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.twentyc-rpc: init at 1.0.0
Date: Sat, 20 Sep 2025 14:44:23 +0000
Message-ID: <444659.patch.5ba62d852ced@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/5ba62d852cedf2611433646bc16c43cf261a34ae
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twentyc-rpc/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/twentyc-rpc/default.nix

diff --git a/pkgs/development/python-modules/twentyc-rpc/default.nix b/pkgs/development/python-modules/twentyc-rpc/default.nix
new file mode 100644
index 000000000000..0f0e6475746f
--- /dev/null
+++ b/pkgs/development/python-modules/twentyc-rpc/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "twentyc-rpc";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "twentyc.rpc";
+    inherit version;
+    hash = "sha256-sR0C662lfdquyr1he6aGrPS9/MsB77LwL6nXrnNhTrE=";
+  };
+
+  build-system = [
+    python.pkgs.poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace poetry.masonry.api poetry.core.masonry.api \
+    --replace "poetry>=" "poetry-core>="
+  '';
+
+  dependencies = with python.pkgs; [
+    requests
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "twentyc.rpc"
+  ];
+
+  meta = {
+    description = "Client for 20c's RESTful API";
+    homepage = "https://pypi.org/project/twentyc.rpc/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "twentyc-rpc";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 262377f45b1a..d36330194611 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18826,6 +18826,8 @@ self: super: with self; {
 
   twentemilieu = callPackage ../development/python-modules/twentemilieu { };
 
+  twentyc-rpc = callPackage ../development/python-modules/twentyc-rpc { };
+
   twiggy = callPackage ../development/python-modules/twiggy { };
 
   twilio = callPackage ../development/python-modules/twilio { };
