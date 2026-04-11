From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysteamauth2: init at 1.1.9
Date: Sat, 11 Apr 2026 20:18:28 +0000
Message-ID: <509074.patch.a5f09040cde9@nixpkgs.nixlore.dev>
In-Reply-To: <509074@nixpkgs.nixlore.dev>
References: <509074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509074/commits/a5f09040cde92f5171f79791326ab3deb6715974
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysteamauth2/default.nix   | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysteamauth2/default.nix

diff --git a/pkgs/development/python-modules/pysteamauth2/default.nix b/pkgs/development/python-modules/pysteamauth2/default.nix
new file mode 100644
index 000000000000..825df02bf71d
--- /dev/null
+++ b/pkgs/development/python-modules/pysteamauth2/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  aiohttp,
+  bitstring,
+  protobuf,
+  pydantic,
+  rsa,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysteamauth2";
+  version = "1.1.9";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-0MDKRAeVJSHy/VjlOk2RwOT4eb8JBkolVSqiZkwOOZ8=";
+  };
+
+  # relax dependency versions
+  postPatch = ''
+    sed -i -E 's/==[0-9\.]+//g' setup.py
+  '';
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    bitstring
+    protobuf
+    pydantic
+    rsa
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "pysteamauth" ];
+
+  meta = {
+    description = "Asynchronous python library for Steam authorization using protobuf";
+    homepage = "https://github.com/AdiEcho/pysteamauth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e21a14733ed8..a16960f1614c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15147,6 +15147,8 @@ self: super: with self; {
 
   pystatgrab = callPackage ../development/python-modules/pystatgrab { };
 
+  pysteamauth2 = callPackage ../development/python-modules/pysteamauth2 { };
+
   pystemd = callPackage ../development/python-modules/pystemd { inherit (pkgs) systemd; };
 
   pystemmer = callPackage ../development/python-modules/pystemmer { };
