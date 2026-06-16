From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.warrant: modernize
Date: Tue, 16 Jun 2026 12:10:50 +0000
Message-ID: <532301.patch.993bcc931b1f@nixpkgs.nixlore.dev>
In-Reply-To: <532301@nixpkgs.nixlore.dev>
References: <532301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532301/commits/993bcc931b1f0c9956fc4ec8c6816b1d0a90f8a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warrant/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
index 47cfa4049ed8..a12173be23a4 100644
--- a/pkgs/development/python-modules/warrant/default.nix
+++ b/pkgs/development/python-modules/warrant/default.nix
@@ -16,19 +16,21 @@ buildPythonPackage {
   version = "0.6.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   # move to fetchPyPi when https://github.com/capless/warrant/issues/97 is fixed
   src = fetchFromGitHub {
     owner = "capless";
     repo = "warrant";
     rev = "ff2e4793d8479e770f2461ef7cbc0c15ee784395";
-    sha256 = "0gw3crg64p1zx3k5js0wh0x5bldgs7viy4g8hld9xbka8q0374hi";
+    hash = "sha256-EZIzAEZqrp4ahegRH/fRr9FVOoAcaFnm6D9cYl5mgz8=";
   };
 
   patches = [
     (fetchpatch {
       name = "fix-pip10-compat.patch";
       url = "https://github.com/capless/warrant/commit/ae17d17d9888b9218a8facf6f6ad0bf4adae9a12.patch";
-      sha256 = "1lvqi2qfa3kxdz05ab2lc7xnd3piyvvnz9kla2jl4pchi876z17c";
+      hash = "sha256-7IRvDoqQXUKlUHSmb/f28Y5m+2FULFXAb30O5bCIeNM=";
     })
   ];
 
@@ -37,7 +39,7 @@ buildPythonPackage {
   # this needs to go when 0.6.2 or later is released
   postPatch = ''
     substituteInPlace requirements.txt \
-      --replace "python-jose-cryptodome>=1.3.2" "python-jose>=2.0.0"
+      --replace-fail "python-jose-cryptodome>=1.3.2" "python-jose>=2.0.0"
   '';
 
   nativeCheckInputs = [ mock ];
@@ -52,6 +54,8 @@ buildPythonPackage {
   # all the checks are failing
   doCheck = false;
 
+  pythonImportsCheck = [ "warrant" ];
+
   meta = {
     description = "Python library for using AWS Cognito with support for SRP";
     homepage = "https://github.com/capless/warrant";
