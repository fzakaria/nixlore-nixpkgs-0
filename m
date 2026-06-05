From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aprslib: migrate to pyproject
Date: Fri, 05 Jun 2026 02:47:37 +0000
Message-ID: <528194.patch.5ac969ba6181@nixpkgs.nixlore.dev>
In-Reply-To: <528194@nixpkgs.nixlore.dev>
References: <528194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528194/commits/5ac969ba618179f5783e82b3f33af8afee1c78f5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aprslib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aprslib/default.nix b/pkgs/development/python-modules/aprslib/default.nix
index b54b607636ed..7894172af098 100644
--- a/pkgs/development/python-modules/aprslib/default.nix
+++ b/pkgs/development/python-modules/aprslib/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   fetchpatch,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aprslib";
   version = "0.7.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rossengeorgiev";
@@ -25,6 +26,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   doCheck = false; # mox3 is disabled on python311
 
   nativeCheckInputs = [ pytestCheckHook ];
