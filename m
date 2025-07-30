From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.keeper-secrets-manager-core: init at 16.6.4
Date: Wed, 30 Jul 2025 08:43:28 +0000
Message-ID: <429556.patch.a3ae3d909f44@nixpkgs.nixlore.dev>
In-Reply-To: <429556@nixpkgs.nixlore.dev>
References: <429556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429556/commits/a3ae3d909f4419c70c68525718f09d274b6faa09
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../keeper-secrets-manager-core/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-secrets-manager-core/default.nix

diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
new file mode 100644
index 000000000000..53ad95dbbceb
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  cryptography,
+  importlib-metadata,
+}:
+
+buildPythonPackage rec {
+  pname = "keeper-secrets-manager-core";
+  version = "16.6.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "keeper-secrets-manager-core";
+    inherit version;
+    hash = "sha256-msgx3wZmucvqYltfe7UfqWRFrEIFdQvEzSpeD8Lki+Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    cryptography
+    importlib-metadata
+  ];
+
+  pythonImportsCheck = [ "keeper_secrets_manager_core" ];
+
+  meta = {
+    description = "Core library for Keeper Secrets Manager";
+    homepage = "https://github.com/Keeper-Security/secrets-manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sdubey-ks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 118049a86359..fe989dc9c7f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7675,6 +7675,10 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-secrets-manager-core =
+    callPackage ../development/python-modules/keeper-secrets-manager-core
+      { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   keepkey-agent = callPackage ../development/python-modules/keepkey-agent { };
