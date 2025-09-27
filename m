From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] irrd: modernize
Date: Sat, 27 Sep 2025 08:18:05 +0000
Message-ID: <446574.patch.05a81726bf90@nixpkgs.nixlore.dev>
In-Reply-To: <446574@nixpkgs.nixlore.dev>
References: <446574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446574/commits/05a81726bf906786d3d8a1543c2b6a3afc77c066
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irrd/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index 92d58918c001..b9d5343b0031 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -42,7 +42,7 @@ in
 py.pkgs.buildPythonPackage rec {
   pname = "irrd";
   version = "4.5.0b1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irrdnet";
@@ -55,11 +55,10 @@ py.pkgs.buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail py-radix py-radix-sr
   '';
+
   pythonRelaxDeps = true;
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   nativeCheckInputs = [
     git
@@ -76,7 +75,7 @@ py.pkgs.buildPythonPackage rec {
     httpx
   ]);
 
-  propagatedBuildInputs =
+  dependencies =
     with py.pkgs;
     [
       python-gnupg
