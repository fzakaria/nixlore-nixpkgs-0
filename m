From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylint-django: fix build
Date: Sun, 25 Oct 2026 21:31:38 +0000
Message-ID: <578986.patch.e31c6bd5f9d3@nixpkgs.nixlore.dev>
In-Reply-To: <578986@nixpkgs.nixlore.dev>
References: <578986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578986/commits/e31c6bd5f9d37124246abf4179c2d9b10c1eda52
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint-django/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
index 87819692b924..b07d78c617aa 100644
--- a/pkgs/development/python-modules/pylint-django/default.nix
+++ b/pkgs/development/python-modules/pylint-django/default.nix
@@ -7,6 +7,7 @@
   factory-boy,
   fetchFromGitHub,
   poetry-core,
+  pylint,
   pylint-plugin-utils,
   pytestCheckHook,
 }:
@@ -25,7 +26,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ pylint-plugin-utils ];
+  dependencies = [
+    pylint
+    pylint-plugin-utils
+  ];
 
   optional-dependencies = {
     with_django = [ django ];
