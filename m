From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.class-doc: drop
Date: Wed, 18 Nov 2026 17:18:46 +0000
Message-ID: <590004.patch.e64646c0e4fb@nixpkgs.nixlore.dev>
In-Reply-To: <590004@nixpkgs.nixlore.dev>
References: <590004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590004/commits/e64646c0e4fb5482dd88a7c0e751659a362dd1bf
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer used by octoprint or any other package.
Since it hasn't been updated in over five years
it is now droped.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/class-doc/default.nix      | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/class-doc/default.nix

diff --git a/pkgs/development/python-modules/class-doc/default.nix b/pkgs/development/python-modules/class-doc/default.nix
deleted file mode 100644
index b5c5d4b37fe8..000000000000
--- a/pkgs/development/python-modules/class-doc/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
-  more-itertools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage {
-  pname = "class-doc";
-  version = "0.2.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "danields761";
-    repo = "class-doc";
-    rev = "9b122d85ce667d096ebee75a49350bbdbd48686d"; # no 0.2.6 version tag
-    hash = "sha256-4Sn/TuBvBpl1nvJBg327+sVrjGavkYKEYP32DwLWako=";
-  };
-
-  patches = [
-    # https://github.com/danields761/class-doc/pull/2
-    (fetchpatch {
-      name = "poetry-to-poetry-core.patch";
-      url = "https://github.com/danields761/class-doc/commit/03b224ad0a6190c30e4932fa2ccd4a7f0c5c4b5d.patch";
-      hash = "sha256-shWPRaZkvtJ1Ae17aCOm6eLs905jxwq84SWOrChEs7M=";
-    })
-  ];
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [ more-itertools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "class_doc" ];
-
-  meta = {
-    description = "Extract attributes docstrings defined in various ways";
-    homepage = "https://github.com/danields761/class-doc";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gador ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b19e5fbf8cfa..029a81eae182 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -174,6 +174,7 @@ mapAliases {
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
+  class-doc = throw "'class-doc' has been removed as its no longer used and no longer updated '"; # Added 2026-11-18
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
   cmd2_4 = cmd2; # added 2026-11-14
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5397bad75eec..3cdd6727c6d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3226,8 +3226,6 @@ self: super: with self; {
 
   clarifai-protocol = callPackage ../development/python-modules/clarifai-protocol { };
 
-  class-doc = callPackage ../development/python-modules/class-doc { };
-
   classify-imports = callPackage ../development/python-modules/classify-imports { };
 
   claude-agent-sdk = callPackage ../development/python-modules/claude-agent-sdk { };
