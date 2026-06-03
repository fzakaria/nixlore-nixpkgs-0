From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.avro-python3: migrate to pyproject
Date: Wed, 03 Jun 2026 15:38:54 +0000
Message-ID: <527629.patch.8f46736a5f66@nixpkgs.nixlore.dev>
In-Reply-To: <527629@nixpkgs.nixlore.dev>
References: <527629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527629/commits/8f46736a5f665ecda9b498ab327f9bac6b3a5e81
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro-python3/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/avro-python3/default.nix b/pkgs/development/python-modules/avro-python3/default.nix
index 76e66516ce24..455693f55be5 100644
--- a/pkgs/development/python-modules/avro-python3/default.nix
+++ b/pkgs/development/python-modules/avro-python3/default.nix
@@ -5,12 +5,13 @@
   isPy3k,
   pycodestyle,
   isort,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "avro-python3";
   version = "1.10.2";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     sha256 = "3b63f24e6b04368c3e4a6f923f484be0230d821aad65ac36108edbff29e9aaab";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     pycodestyle
     isort
