From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arxiv2bib: migrate to pyproject
Date: Fri, 05 Jun 2026 04:50:23 +0000
Message-ID: <528220.patch.970e4565a536@nixpkgs.nixlore.dev>
In-Reply-To: <528220@nixpkgs.nixlore.dev>
References: <528220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528220/commits/970e4565a536bca81d62338daa3604d33848250d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arxiv2bib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
index 90a9c31a4c07..cf83988d5f6b 100644
--- a/pkgs/development/python-modules/arxiv2bib/default.nix
+++ b/pkgs/development/python-modules/arxiv2bib/default.nix
@@ -3,13 +3,14 @@
   lib,
   fetchFromGitHub,
   mock,
+  setuptools,
   unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "arxiv2bib";
   version = "1.0.8";
-  format = "setuptools";
+  pyproject = true;
 
   # Missing tests on Pypi
   src = fetchFromGitHub {
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     sha256 = "1kp2iyx20lpc9dv4qg5fgwf83a1wx6f7hj1ldqyncg0kn9xcrhbg";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     unittestCheckHook
     mock
