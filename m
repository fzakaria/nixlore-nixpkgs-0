From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iglo: init at 1.2.7
Date: Sat, 23 Aug 2025 05:06:20 +0000
Message-ID: <436079.patch.15b8551c882e@nixpkgs.nixlore.dev>
In-Reply-To: <436079@nixpkgs.nixlore.dev>
References: <436079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436079/commits/15b8551c882ef641c680b6ff3316d14b0a7bd7c2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iglo/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/iglo/default.nix

diff --git a/pkgs/development/python-modules/iglo/default.nix b/pkgs/development/python-modules/iglo/default.nix
new file mode 100644
index 000000000000..3bac1a68efbd
--- /dev/null
+++ b/pkgs/development/python-modules/iglo/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "iglo";
+  version = "1.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jesserockz";
+    repo = "python-iglo";
+    tag = "v${version}";
+    hash = "sha256-torDjfQcQ+ytv/Qab7PNugt1eLQJ0pPPz6p4f4kcFws=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  build-system = [ setuptools ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "iglo" ];
+
+  meta = {
+    description = "Library to control iGlo based RGB lights";
+    homepage = "https://github.com/jesserockz/python-iglo";
+    changelog = "https://github.com/jesserockz/python-iglo/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b9e90dcfdcb..80dce69470c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6906,6 +6906,8 @@ self: super: with self; {
     inherit (pkgs) cgal_5 libxml2;
   };
 
+  iglo = callPackage ../development/python-modules/iglo { };
+
   igloohome-api = callPackage ../development/python-modules/igloohome-api { };
 
   ignite = callPackage ../development/python-modules/ignite { };
