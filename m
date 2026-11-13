From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: use GitHub releases for update script
Date: Fri, 13 Nov 2026 00:43:49 +0000
Message-ID: <587448.patch.e61f40088c84@nixpkgs.nixlore.dev>
In-Reply-To: <587448@nixpkgs.nixlore.dev>
References: <587448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587448/commits/e61f40088c849cf76178be94437dda6b39657b93
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/ba/bazarr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index cd25996a6583..0d1f247522ba 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -104,7 +104,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tests.smoke-test = nixosTests.bazarr;
 
     updateScript = nix-update-script {
-      extraArgs = lib.cli.toCommandLineGNU { } { subpackage = "frontend"; };
+      extraArgs = lib.cli.toCommandLineGNU { } {
+        subpackage = "frontend";
+        use-github-releases = true;
+      };
     };
   };
 
