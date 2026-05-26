From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypresence: 4.3.0-unstable-2025-03-27 -> 4.6.1
Date: Tue, 26 May 2026 16:03:51 +0000
Message-ID: <524493.patch.15577f90e5e5@nixpkgs.nixlore.dev>
In-Reply-To: <524493@nixpkgs.nixlore.dev>
References: <524493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524493/commits/15577f90e5e5b473f1c2005c1c0d67929e776eb7
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypresence/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypresence/default.nix b/pkgs/development/python-modules/pypresence/default.nix
index 799ba2e0be03..dfc2e9cc2fb2 100644
--- a/pkgs/development/python-modules/pypresence/default.nix
+++ b/pkgs/development/python-modules/pypresence/default.nix
@@ -4,17 +4,19 @@
   fetchFromGitHub,
   setuptools,
 }:
-
+let
+  version = "4.6.1";
+in
 buildPythonPackage {
   pname = "pypresence";
-  version = "4.3.0-unstable-2025-03-27";
+  inherit version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qwertyquerty";
     repo = "pypresence";
-    rev = "4e882c36d0f800c016c15977243ac9a49177095a";
-    hash = "sha256-DjwDmQMbI9tV40TTe1CthhphoysKSFICrRhqijJjIAE=";
+    tag = "v${version}";
+    hash = "sha256-VvVHJ3S+Yusq4cK4KyDQlnL3VwAyrZqNKYzEgJPU8Vk=";
   };
 
   build-system = [ setuptools ];
