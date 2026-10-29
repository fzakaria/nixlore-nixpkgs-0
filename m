From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puncia: 0.30 -> 0.42
Date: Thu, 29 Oct 2026 23:54:55 +0000
Message-ID: <580728.patch.064c51d54843@nixpkgs.nixlore.dev>
In-Reply-To: <580728@nixpkgs.nixlore.dev>
References: <580728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580728/commits/064c51d54843d32995411ebff6ab3e57b390f00b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ARPSyndicate/puncia/releases/tag/v0.42
---
 pkgs/by-name/pu/puncia/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/puncia/package.nix b/pkgs/by-name/pu/puncia/package.nix
index 1ce92b769872..29b1e31333ec 100644
--- a/pkgs/by-name/pu/puncia/package.nix
+++ b/pkgs/by-name/pu/puncia/package.nix
@@ -6,19 +6,25 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "puncia";
-  version = "0.30";
+  version = "0.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ARPSyndicate";
     repo = "puncia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-woy8JL+yFOYUsAhYWxyskUj/hT3JmwrhKHg3JHyWzNY=";
+    hash = "sha256-SxwMO8fKcM8ZROiOoDlpmLOF/3qd27iUCzMhxbRHTZc=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [ requests ];
+  dependencies = with python3.pkgs; [
+    aiofiles
+    aiohttp
+    multidict
+    requests
+    rich
+  ];
 
   # Project has no tests
   doCheck = false;
