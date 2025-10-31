From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycync: 0.4.2 -> 0.4.3
Date: Fri, 31 Oct 2025 04:53:39 +0000
Message-ID: <457153.patch.4a06cd9d4c57@nixpkgs.nixlore.dev>
In-Reply-To: <457153@nixpkgs.nixlore.dev>
References: <457153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457153/commits/4a06cd9d4c57f9e5f510322f3323d5516d81b442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kinachi249/pycync/compare/v0.4.2...v0.4.3

Changelog: https://github.com/Kinachi249/pycync/releases/tag/v0.4.3
---
 pkgs/development/python-modules/pycync/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycync/default.nix b/pkgs/development/python-modules/pycync/default.nix
index 62dcf3c65b36..199e7ae69e44 100644
--- a/pkgs/development/python-modules/pycync/default.nix
+++ b/pkgs/development/python-modules/pycync/default.nix
@@ -7,18 +7,21 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pycync";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
+  disabled = pythonOlder "3.13";
+
   src = fetchFromGitHub {
     owner = "Kinachi249";
     repo = "pycync";
     tag = "v${version}";
-    hash = "sha256-PDCS+ucfO5RRvTshGGjxir3ez7L405k5tL5svMxZMsg=";
+    hash = "sha256-UjodZbgicTiJV4T5yqWy5J4oAeZGbggVfaPMoDmL74M=";
   };
 
   build-system = [ hatchling ];
