From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.user-agents: migrate to pyproject
Date: Wed, 15 Jul 2026 05:05:41 +0000
Message-ID: <542079.patch.6a6c65e3ccb6@nixpkgs.nixlore.dev>
In-Reply-To: <542079@nixpkgs.nixlore.dev>
References: <542079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542079/commits/6a6c65e3ccb665b64e4a528206c72ff2fb1cf41e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/user-agents/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/user-agents/default.nix b/pkgs/development/python-modules/user-agents/default.nix
index 072c3185b234..7945a349b167 100644
--- a/pkgs/development/python-modules/user-agents/default.nix
+++ b/pkgs/development/python-modules/user-agents/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   ua-parser,
 }:
 
 buildPythonPackage rec {
   pname = "user-agents";
   version = "2.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   # PyPI is missing devices.json
   src = fetchFromGitHub {
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     sha256 = "0pcbjqj21c2ixhl414bh2h8khi8y1igzfpkyqwan1pakix0lq45a";
   };
 
-  propagatedBuildInputs = [ ua-parser ];
+  build-system = [ setuptools ];
+
+  dependencies = [ ua-parser ];
 
   meta = {
     description = "Python library to identify devices by parsing user agent strings";
