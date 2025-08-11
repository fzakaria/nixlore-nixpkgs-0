From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.electrickiwi-api: init at 0.9.14
Date: Mon, 11 Aug 2025 02:19:14 +0000
Message-ID: <432678.patch.f6a46d05584e@nixpkgs.nixlore.dev>
In-Reply-To: <432678@nixpkgs.nixlore.dev>
References: <432678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432678/commits/f6a46d05584e59c5bf69dff4cc38c25bc64e85e4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electrickiwi-api/default.nix              | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/electrickiwi-api/default.nix

diff --git a/pkgs/development/python-modules/electrickiwi-api/default.nix b/pkgs/development/python-modules/electrickiwi-api/default.nix
new file mode 100644
index 000000000000..a71b5d43405e
--- /dev/null
+++ b/pkgs/development/python-modules/electrickiwi-api/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "electrickiwi-api";
+  version = "0.9.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mikey0000";
+    repo = "EK-API";
+    tag = "v${version}";
+    hash = "sha256-UXweOz5olwx3ZI2M7eI1n729tqfLiWszV2zTWbrA9CM=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "electrickiwi_api" ];
+
+  # Tests require authentication credentials
+  doCheck = false;
+
+  meta = {
+    description = "Python library for interfacing with the Electric Kiwi power company API";
+    homepage = "https://github.com/mikey0000/EK-API";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..152f58205ba4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4581,6 +4581,8 @@ self: super: with self; {
 
   elasticsearchdsl = self.elasticsearch-dsl;
 
+  electrickiwi-api = callPackage ../development/python-modules/electrickiwi-api { };
+
   electrum-aionostr = callPackage ../development/python-modules/electrum-aionostr { };
 
   electrum-ecc = callPackage ../development/python-modules/electrum-ecc { };
