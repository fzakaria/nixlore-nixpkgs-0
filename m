From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certgraph: 20220513 -> 0.1.2
Date: Wed, 17 Dec 2025 13:51:51 +0000
Message-ID: <471675.patch.8336ef615107@nixpkgs.nixlore.dev>
In-Reply-To: <471675@nixpkgs.nixlore.dev>
References: <471675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471675/commits/8336ef615107a7089eb9ed8b03f335d93bd5992c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lanrat/certgraph/compare/v20220513...v0.1.2

Changelog: https://github.com/lanrat/certgraph/releases/tag/v0.1.2
---
 pkgs/by-name/ce/certgraph/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ce/certgraph/package.nix b/pkgs/by-name/ce/certgraph/package.nix
index ddf6ebe2b302..0d67979a3931 100644
--- a/pkgs/by-name/ce/certgraph/package.nix
+++ b/pkgs/by-name/ce/certgraph/package.nix
@@ -2,26 +2,38 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "certgraph";
-  version = "20220513";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "lanrat";
     repo = "certgraph";
-    rev = version;
-    sha256 = "sha256-7tvPiJHZE9X7I79DFNF1ZAQiaAkrtrXiD2fY7AkbWMk=";
+    tag = "v${version}";
+    hash = "sha256-WlNrKmny4fODnSEkP8HUF+VzMX1/LKYMdSnm7DON8Po=";
   };
 
-  vendorHash = "sha256-ErTn7pUCtz6ip2kL8FCe+3Rhs876xtqto+z5nZqQ6cI=";
+  vendorHash = "sha256-4wj96eDibGB3oX56yIr01CYLZCYMFnfoaPWaNdFH7IE=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X=main.version=${version}"
+  ];
+
+  doInstallCheck = true;
 
   meta = {
     description = "Intelligence tool to crawl the graph of certificate alternate names";
-    mainProgram = "certgraph";
     homepage = "https://github.com/lanrat/certgraph";
-    license = with lib.licenses; [ gpl2Only ];
+    changelog = "https://github.com/lanrat/certgraph/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "certgraph";
   };
 }
