From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.typesentry: drop
Date: Mon, 26 Jan 2026 00:48:43 +0000
Message-ID: <483826.patch.b7279ae6d7b6@nixpkgs.nixlore.dev>
In-Reply-To: <483826@nixpkgs.nixlore.dev>
References: <483826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483826/commits/b7279ae6d7b63334f605416299cbb80b44697189
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typesentry/default.nix     | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/typesentry/default.nix

diff --git a/pkgs/development/python-modules/typesentry/default.nix b/pkgs/development/python-modules/typesentry/default.nix
deleted file mode 100644
index 649d10fb2049..000000000000
--- a/pkgs/development/python-modules/typesentry/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  colorama,
-  pytestCheckHook,
-}:
-
-buildPythonPackage {
-  pname = "typesentry";
-  version = "0.2.7";
-  format = "setuptools";
-
-  # Only wheel distribution is available on PyPi.
-  src = fetchFromGitHub {
-    owner = "h2oai";
-    repo = "typesentry";
-    rev = "0ca8ed0e62d15ffe430545e7648c9a9b2547b49c";
-    sha256 = "0z615f9dxaab3bay3v27j7q99qm6l6q8xv872yvsp87sxj7apfki";
-  };
-
-  propagatedBuildInputs = [ colorama ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Python 2.7 & 3.5+ runtime type-checker";
-    homepage = "https://github.com/h2oai/typesentry";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a540280d54f2..d6c65e2ed9ba 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -517,6 +517,7 @@ mapAliases {
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
+  typesentry = throw "typesentry was removed because it was broken and unmaintained"; # added 2026-02-02
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
   typical = throw "'typical' has been removed as it was broken and archived upstream"; # Added 2025-11-27
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba7043d0f868..05afd5e13696 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20008,8 +20008,6 @@ self: super: with self; {
     inherit (pkgs) typesense curl;
   };
 
-  typesentry = callPackage ../development/python-modules/typesentry { };
-
   typeshed-client = callPackage ../development/python-modules/typeshed-client { };
 
   typing = null;
