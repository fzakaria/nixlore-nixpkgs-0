From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.thorlabspm100: migrate to pyproject
Date: Fri, 14 Aug 2026 21:59:28 +0000
Message-ID: <552803.patch.86fd8d0de29b@nixpkgs.nixlore.dev>
In-Reply-To: <552803@nixpkgs.nixlore.dev>
References: <552803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552803/commits/86fd8d0de29b18a072fa6a25c56a70e56b5dbeb1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thorlabspm100/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
index 84c6b88e259d..52195a1fffd7 100644
--- a/pkgs/development/python-modules/thorlabspm100/default.nix
+++ b/pkgs/development/python-modules/thorlabspm100/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "thorlabspm100";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clade";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-X4qEow6u4aE0sbFwZfK3YEso2RS0c9j4iaWJPHaPQV4=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
