From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.djoser: relax on social-auth-app-django
Date: Fri, 10 Jul 2026 13:54:45 +0000
Message-ID: <540351.patch.7fee2064f4f1@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/7fee2064f4f16b79780105a9396be6973c485aba
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djoser/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
index cad26f0dc57c..ae496817e9ee 100644
--- a/pkgs/development/python-modules/djoser/default.nix
+++ b/pkgs/development/python-modules/djoser/default.nix
@@ -12,6 +12,7 @@ buildPythonPackage rec {
   pname = "djoser";
   version = "2.3.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sunscrapers";
@@ -28,6 +29,8 @@ buildPythonPackage rec {
     social-auth-app-django
   ];
 
+  pythonRelaxDeps = [ "social-auth-app-django" ];
+
   # djet isn't packaged yet
   # nativeCheckInputs = [ pytestCheckHook ];
 
