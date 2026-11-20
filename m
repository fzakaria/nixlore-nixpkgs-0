From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] bazarr: use GitHub releases for update script
Date: Fri, 20 Nov 2026 17:47:34 +0000
Message-ID: <590938.patch.94385856f40d@nixpkgs.nixlore.dev>
In-Reply-To: <590938@nixpkgs.nixlore.dev>
References: <590938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590938/commits/94385856f40d1565153fb57ff7218ded2a0f9f60
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit e61f40088c849cf76178be94437dda6b39657b93)
---
 pkgs/by-name/ba/bazarr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 780e68e732ce..acfabc048f2c 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -105,7 +105,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tests.smoke-test = nixosTests.bazarr;
 
     updateScript = nix-update-script {
-      extraArgs = lib.cli.toCommandLineGNU { } { subpackage = "frontend"; };
+      extraArgs = lib.cli.toCommandLineGNU { } {
+        subpackage = "frontend";
+        use-github-releases = true;
+      };
     };
   };
 
