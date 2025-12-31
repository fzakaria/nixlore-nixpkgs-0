From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-autodoc2: fix build with astroid 4
Date: Wed, 31 Dec 2025 20:21:37 +0000
Message-ID: <475713.patch.0434f3071a6a@nixpkgs.nixlore.dev>
In-Reply-To: <475713@nixpkgs.nixlore.dev>
References: <475713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475713/commits/0434f3071a6a34cb911307a14e976e30da4bf7f7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-autodoc2/default.nix       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-autodoc2/default.nix b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
index d50c265dab7c..edcddd2b3462 100644
--- a/pkgs/development/python-modules/sphinx-autodoc2/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc2/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchDebianPatch,
   pythonOlder,
 
   flit-core,
@@ -30,6 +31,17 @@ buildPythonPackage rec {
     hash = "sha256-Wu079THK1mHVilD2Fx9dIzuIOOYOXpo/EMxVczNutCI=";
   };
 
+  patches = [
+    # compatibility with astroid 4, see: https://github.com/sphinx-extensions2/sphinx-autodoc2/pull/93
+    (fetchDebianPatch {
+      pname = "python-sphinx-autodoc2";
+      inherit version;
+      debianRevision = "9";
+      patch = "astroid-4.patch";
+      hash = "sha256-tRWDee30GSQ+AobCAHdtw65B6YyRpzn7kW5rzK7/QOk=";
+    })
+  ];
+
   build-system = [ flit-core ];
 
   dependencies = [
