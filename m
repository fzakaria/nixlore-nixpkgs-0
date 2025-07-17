From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.keeper-secrets-manager-core: init at 16.6.4
Date: Thu, 17 Jul 2025 14:07:48 +0000
Message-ID: <426114.patch.6686ac44d3ae@nixpkgs.nixlore.dev>
In-Reply-To: <426114@nixpkgs.nixlore.dev>
References: <426114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426114/commits/6686ac44d3aef653822657be5f3beaf0142aa763
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../keeper-secrets-manager-core/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-secrets-manager-core/default.nix

diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
new file mode 100644
index 000000000000..4cec7359f903
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, requests
+, cryptography
+, importlib-metadata
+}:
+buildPythonPackage rec {
+  pname = "keeper-secrets-manager-core";
+  version = "16.6.4";
+  pyproject = true;
+  src = fetchPypi {
+    pname = "keeper-secrets-manager-core";
+    inherit version;
+    hash = "sha256-msgx3wZmucvqYltfe7UfqWRFrEIFdQvEzSpeD8Lki+Y=";
+  };
+  nativeBuildInputs = [ setuptools ];
+  propagatedBuildInputs = [
+    requests
+    cryptography
+    importlib-metadata
+  ];
+  pythonImportsCheck = [ "keeper_secrets_manager_core" ];
+  meta = {
+    description = "Core library for Keeper Secrets Manager";
+    homepage = "https://github.com/Keeper-Security/secrets-manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sdubey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f226210427ea..49599c497054 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7650,6 +7650,8 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-secrets-manager-core = callPackage ../development/python-modules/keeper-secrets-manager-core { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   keepkey-agent = callPackage ../development/python-modules/keepkey-agent { };
