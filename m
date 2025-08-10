From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tami4edgeapi: init at 3.0
Date: Sun, 10 Aug 2025 02:58:06 +0000
Message-ID: <432420.patch.4c899f0a79e8@nixpkgs.nixlore.dev>
In-Reply-To: <432420@nixpkgs.nixlore.dev>
References: <432420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432420/commits/4c899f0a79e80baa09c4a69c9c38476eb960331c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tami4edgeapi/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/tami4edgeapi/default.nix

diff --git a/pkgs/development/python-modules/tami4edgeapi/default.nix b/pkgs/development/python-modules/tami4edgeapi/default.nix
new file mode 100644
index 000000000000..45cf533db170
--- /dev/null
+++ b/pkgs/development/python-modules/tami4edgeapi/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyjwt,
+  pypasser,
+  requests,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "tami4edgeapi";
+  version = "3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "Guy293";
+    repo = "Tami4EdgeAPI";
+    tag = "v${version}";
+    hash = "sha256-rhJ8L6qLDnO50Xp2eqquRinDTQjMxWVSjNL5GQI1gvM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyjwt
+    pypasser
+    requests
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "Tami4EdgeAPI" ];
+
+  meta = {
+    description = "Python API client for Tami4 Edge / Edge+ devices";
+    homepage = "https://github.com/Guy293/Tami4EdgeAPI";
+    changelog = "https://github.com/Guy293/Tami4EdgeAPI/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ea109f352cd..558f2305f96a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17670,6 +17670,8 @@ self: super: with self; {
 
   takethetime = callPackage ../development/python-modules/takethetime { };
 
+  tami4edgeapi = callPackage ../development/python-modules/tami4edgeapi { };
+
   tank-utility = callPackage ../development/python-modules/tank-utility { };
 
   tappy = callPackage ../development/python-modules/tappy { };
