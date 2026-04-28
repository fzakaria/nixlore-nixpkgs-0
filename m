From: "Paul Fariello" <paul@fariello.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mempalace: init at 3.3.3
Date: Tue, 28 Apr 2026 10:46:00 +0000
Message-ID: <514385.patch.dc805b34e193@nixpkgs.nixlore.dev>
In-Reply-To: <514385@nixpkgs.nixlore.dev>
References: <514385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514385/commits/dc805b34e1939bb9697eff2d8ab7f68a54e3ee1c
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mempalace/package.nix         |  5 +++
 .../python-modules/mempalace/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/me/mempalace/package.nix
 create mode 100644 pkgs/development/python-modules/mempalace/default.nix

diff --git a/pkgs/by-name/me/mempalace/package.nix b/pkgs/by-name/me/mempalace/package.nix
new file mode 100644
index 000000000000..de0ab560d5c1
--- /dev/null
+++ b/pkgs/by-name/me/mempalace/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.mempalace
diff --git a/pkgs/development/python-modules/mempalace/default.nix b/pkgs/development/python-modules/mempalace/default.nix
new file mode 100644
index 000000000000..0c4e788ebbda
--- /dev/null
+++ b/pkgs/development/python-modules/mempalace/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  chromadb,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "mempalace";
+  version = "3.3.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ttMVcabQIb7kKOQBmO61xXQohfsXLSSDvbtjoaFFhIc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    chromadb
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "mempalace" ];
+
+  meta = with lib; {
+    description = "Give your AI a memory — mine projects and conversations into a searchable palace";
+    homepage = "https://github.com/MemPalace/mempalace";
+    license = licenses.mit;
+    mainProgram = "mempalace";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a151f9fb1f81..03a3076fbe68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9740,6 +9740,8 @@ self: super: with self; {
 
   memory-tempfile = callPackage ../development/python-modules/memory-tempfile { };
 
+  mempalace = callPackage ../development/python-modules/mempalace { };
+
   memray = callPackage ../development/python-modules/memray { };
 
   meraki = callPackage ../development/python-modules/meraki { };
