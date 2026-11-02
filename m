From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graphql-core: 3.2.7 -> 3.2.13
Date: Mon, 02 Nov 2026 21:37:55 +0000
Message-ID: <582423.patch.43fbe36c868a@nixpkgs.nixlore.dev>
In-Reply-To: <582423@nixpkgs.nixlore.dev>
References: <582423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582423/commits/43fbe36c868abac76efe3b90bfaf7f43167b09d5
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphql-core/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index d2a36319d27b..9704e34cdfee 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage rec {
   pname = "graphql-core";
-  version = "3.2.7";
+  version = "3.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "graphql-core";
     tag = "v${version}";
-    hash = "sha256-ag8yFf6254dX2xNZMKtVBW5QtI5JOZjzgcZveuoeAss=";
+    hash = "sha256-06oxzqUVgmfEQXGmJLgMKw3/gCIMNyyXpwIO4rj7FYc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools>=59,<81"' ""
+      --replace-fail ', "setuptools>=59,<85"' ""
 
     # avoid big pytest-benchmark dependency
     substituteInPlace setup.cfg \
@@ -50,6 +50,6 @@ buildPythonPackage rec {
     description = "Port of graphql-js to Python";
     homepage = "https://github.com/graphql-python/graphql-core";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mirdukkkkk ];
   };
 }
