From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.pybravia: 0.4.1 -> 0.5.1
Date: Fri, 24 Jul 2026 23:53:29 +0000
Message-ID: <545439.patch.4f22b0012919@nixpkgs.nixlore.dev>
In-Reply-To: <545439@nixpkgs.nixlore.dev>
References: <545439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545439/commits/4f22b00129194016b0b2fc04a935436fb19934a4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Drafteed/pybravia/releases/tag/v0.5.1
---
 pkgs/development/python-modules/pybravia/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybravia/default.nix b/pkgs/development/python-modules/pybravia/default.nix
index c082e7bd75ce..453fe2b40037 100644
--- a/pkgs/development/python-modules/pybravia/default.nix
+++ b/pkgs/development/python-modules/pybravia/default.nix
@@ -4,20 +4,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage rec {
   pname = "pybravia";
-  version = "0.4.1";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Drafteed";
     repo = "pybravia";
     tag = "v${version}";
-    hash = "sha256-VNdjdNmWcl8s1jRlA40DHlku3CPL59nJ4pZklZ452FU=";
+    hash = "sha256-Wx+YEEVZB0aGhgaQiC04GKwTY4yV0wj86b/8EJBs5yc=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ hatchling ];
 
   dependencies = [ aiohttp ];
