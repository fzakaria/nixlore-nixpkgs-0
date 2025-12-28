From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.bhopengraph: init at 1.3.0
Date: Sun, 28 Dec 2025 21:48:07 +0000
Message-ID: <474894.patch.987f9f9a019e@nixpkgs.nixlore.dev>
In-Reply-To: <474894@nixpkgs.nixlore.dev>
References: <474894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474894/commits/987f9f9a019ed6deb2954bd0b4b4c6f7d501f038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library to create BloodHound OpenGraphs

https://github.com/p0dalirius/bhopengraph
---
 .../python-modules/bhopengraph/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/bhopengraph/default.nix

diff --git a/pkgs/development/python-modules/bhopengraph/default.nix b/pkgs/development/python-modules/bhopengraph/default.nix
new file mode 100644
index 000000000000..1a35ed31cd92
--- /dev/null
+++ b/pkgs/development/python-modules/bhopengraph/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "bhopengraph";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "p0dalirius";
+    repo = "bhopengraph";
+    tag = "v${version}";
+    hash = "sha256-rpJZhABYsiv3uZdb6zLEYGYMOv8Gyd6kZ9k0d9Ob1FQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "bhopengraph" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Library to create BloodHound OpenGraphs";
+    homepage = "https://github.com/p0dalirius/bhopengraph";
+    changelog = "https://github.com/p0dalirius/bhopengraph/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45622952ab8..cfd3e53adef7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1954,6 +1954,8 @@ self: super: with self; {
 
   bgutil-ytdlp-pot-provider = callPackage ../development/python-modules/bgutil-ytdlp-pot-provider { };
 
+  bhopengraph = callPackage ../development/python-modules/bhopengraph { };
+
   bibtexparser = callPackage ../development/python-modules/bibtexparser { };
 
   bibtexparser_2 = callPackage ../development/python-modules/bibtexparser/2.nix { };
