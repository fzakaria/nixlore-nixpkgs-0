From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-click: fix build with __structuredAttrs
Date: Mon, 12 Oct 2026 21:35:02 +0000
Message-ID: <573388.patch.0519f5bbd7e8@nixpkgs.nixlore.dev>
In-Reply-To: <573388@nixpkgs.nixlore.dev>
References: <573388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573388/commits/0519f5bbd7e8181aca89e4796fd18771c5130f90
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

structuredAtrs is now enabled by default for python packages, so this
list needs to be handled as a native bash array now.
---
 pkgs/by-name/ub/ubports-click/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index 8ac74e640764..cc18d270b4b0 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -140,7 +140,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ''
     # Haven't been able to get them excluded via disabledTest{s,Paths}, just deleting them
     + ''
-      for path in $disabledTestPaths; do
+      for path in ''${disabledTestPaths[@]}; do
         rm -v $path
       done
     '';
