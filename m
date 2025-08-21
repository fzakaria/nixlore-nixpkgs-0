From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.keeper-secrets-manager-core: init at 16.6.4
Date: Thu, 21 Aug 2025 08:07:59 +0000
Message-ID: <435507.patch.e87afc37e2be@nixpkgs.nixlore.dev>
In-Reply-To: <435507@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507/commits/e87afc37e2be6b346e16da5ddc4ebd2a5e9e3d3f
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
index 047ead9dfb73..fc1ab218006c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7725,6 +7725,10 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-secrets-manager-core =
+    callPackage ../development/python-modules/keeper-secrets-manager-core
+      { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   keepkey-agent = callPackage ../development/python-modules/keepkey-agent { };
