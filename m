From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ssdpy: mark as broken on Darwin
Date: Fri, 07 Nov 2025 00:29:38 +0000
Message-ID: <459314.patch.b219e71abf3b@nixpkgs.nixlore.dev>
In-Reply-To: <459314@nixpkgs.nixlore.dev>
References: <459314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459314/commits/b219e71abf3ba6a9fd2ce8b6e56953db58292253
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdpy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
index e5ca5549bfdc..1538fd5042c2 100644
--- a/pkgs/development/python-modules/ssdpy/default.nix
+++ b/pkgs/development/python-modules/ssdpy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -39,13 +40,13 @@ buildPythonPackage rec {
     "test_server_extra_fields"
   ];
 
-  __darwinAllowLocalNetworking = true;
-
   meta = {
     changelog = "https://github.com/MoshiBin/ssdpy/releases/tag/${version}";
     description = "Lightweight, compatible SSDP library for Python";
     homepage = "https://github.com/MoshiBin/ssdpy";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mjm ];
+    # Darwin's network interface names have changed since the package was last updated
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
