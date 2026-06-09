From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.betamax-serializers: migrate to pyproject
Date: Tue, 09 Jun 2026 16:11:39 +0000
Message-ID: <529994.patch.179fb98a0452@nixpkgs.nixlore.dev>
In-Reply-To: <529994@nixpkgs.nixlore.dev>
References: <529994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529994/commits/179fb98a04529f56fc9d0c3fffdbe47f0de24682
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/betamax-serializers/default.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/betamax-serializers/default.nix b/pkgs/development/python-modules/betamax-serializers/default.nix
index 0f3217269062..2a56ddf99fd5 100644
--- a/pkgs/development/python-modules/betamax-serializers/default.nix
+++ b/pkgs/development/python-modules/betamax-serializers/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   betamax,
   pyyaml,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "betamax-serializers";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "0ja9isbjmzzhxdj69s0kdsvw8nkp073w6an6a4liy5vk3fdl2p1l";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     betamax
     pyyaml
