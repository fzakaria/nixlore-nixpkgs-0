From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdiag: 2.7.0 -> 2.9.1
Date: Thu, 27 Nov 2025 15:32:03 +0000
Message-ID: <465646.patch.9cb6fbfdf8be@nixpkgs.nixlore.dev>
In-Reply-To: <465646@nixpkgs.nixlore.dev>
References: <465646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465646/commits/9cb6fbfdf8be3fe5bfed57439b00e5223667967e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/farrokhi/dnsdiag/releases/tag/v2.9.1
---
 pkgs/by-name/dn/dnsdiag/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdiag/package.nix b/pkgs/by-name/dn/dnsdiag/package.nix
index ae1da2edbd49..c182a89d86a7 100644
--- a/pkgs/by-name/dn/dnsdiag/package.nix
+++ b/pkgs/by-name/dn/dnsdiag/package.nix
@@ -1,21 +1,23 @@
 {
   lib,
-  python3,
   fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dnsdiag";
-  version = "2.7.0";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "farrokhi";
     repo = "dnsdiag";
     tag = "v${version}";
-    hash = "sha256-VTxIKqc7yFTLx7VLEjb4UwPKAmSD+4X+ZHrmriScVGA=";
+    hash = "sha256-2sFOjWjPzIT1ot0G60KvMrvlS6anHxCf/Cbh1cAXypo=";
   };
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
@@ -33,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "DNS Measurement, Troubleshooting and Security Auditing Toolset";
     homepage = "https://github.com/farrokhi/dnsdiag";
-    changelog = "https://github.com/farrokhi/dnsdiag/releases/tag/v${version}";
+    changelog = "https://github.com/farrokhi/dnsdiag/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "dnsdiag";
