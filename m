From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.badges: init at 1.0.0-unstable-2026-01-05
Date: Tue, 13 Jan 2026 18:18:38 +0000
Message-ID: <479770.patch.f5b5776068a2@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/f5b5776068a201ee146047d460ac45879bca3940
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helpers for terminal output, interactive prompts, structured tables
and ASCII world map

https://github.com/EntySec/Badges
---
 .../python-modules/badges/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/badges/default.nix

diff --git a/pkgs/development/python-modules/badges/default.nix b/pkgs/development/python-modules/badges/default.nix
new file mode 100644
index 000000000000..9b2214ac826d
--- /dev/null
+++ b/pkgs/development/python-modules/badges/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colorscript,
+  getch,
+  prompt-toolkit,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "badges";
+  version = "1.0.0-unstable-2026-01-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EntySec";
+    repo = "Badges";
+    # https://github.com/EntySec/Badges/issues/6
+    rev = "5fdc197864ee9488281cd8d9a64170671ec88dba";
+    hash = "sha256-oiG2nx3hZqwMDjCUQYFu6SH9C1ocrZrjOIn2hC8gsVQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorscript
+    getch
+    prompt-toolkit
+  ];
+
+  pythonImportsCheck = [ "badges" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Helpers for terminal output, interactive prompts, structured tables and ASCII world map";
+    homepage = "https://github.com/EntySec/Badges";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d69e2dc4cdea..d35fd7a55dc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1750,6 +1750,8 @@ self: super: with self; {
 
   badauth = callPackage ../development/python-modules/badauth { };
 
+  badges = callPackage ../development/python-modules/badges { };
+
   badldap = callPackage ../development/python-modules/badldap { };
 
   badsecrets = callPackage ../development/python-modules/badsecrets { };
