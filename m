From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.python-zbar: fix build failure
Date: Sat, 08 Aug 2026 00:19:39 +0000
Message-ID: <550350.patch.275eed837a96@nixpkgs.nixlore.dev>
In-Reply-To: <550350@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350/commits/275eed837a96f71fe462ca47a606b0ae9b1bf673
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-zbar/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-zbar/default.nix b/pkgs/development/python-modules/python-zbar/default.nix
index b77cffd6820a..ae3b713ae203 100644
--- a/pkgs/development/python-modules/python-zbar/default.nix
+++ b/pkgs/development/python-modules/python-zbar/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-zbar";
+  pname = "zbar";
   version = "0.23.93";
   pyproject = true;
 
@@ -22,6 +22,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     cd python
+    substituteInPlace ./setup.py \
+      --replace-fail "version = '0.22.2'" "version = '0.23.93'"
   '';
 
   build-system = [ setuptools ];
