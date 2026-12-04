From: "David Sierra DiazGranados" <davidsierradz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions: build manual extensions against the pinned package set
Date: Fri, 04 Dec 2026 18:46:24 +0000
Message-ID: <597605.patch.5eadef1c16fa@nixpkgs.nixlore.dev>
In-Reply-To: <597605@nixpkgs.nixlore.dev>
References: <597605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597605/commits/5eadef1c16fa1fbea28c4bc717cdc15540d54815
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extensions-manual.nix was given python3.pkgs instead of azure-cli's own packageset (py.pkgs). Any manual extension that depends on a package azure-cli pins got a second, unpinned copy of it, and the build failed with pythonCatchConflictsPhase
---
 pkgs/by-name/az/azure-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index afb1c2ac88ce..dbbc210eb8f4 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -116,7 +116,7 @@ let
   ) (builtins.fromJSON (builtins.readFile ./extensions-generated.json));
   extensions-manual = callPackages ./extensions-manual.nix {
     inherit mkAzExtension;
-    python3Packages = python3.pkgs;
+    python3Packages = py.pkgs;
   };
   extensions = extensions-generated // extensions-manual;
 
