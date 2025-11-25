From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.self-deploy: fix nix-build argument format
Date: Tue, 25 Nov 2025 10:50:54 +0000
Message-ID: <464886.patch.a68b2cbfb8e0@nixpkgs.nixlore.dev>
In-Reply-To: <464886@nixpkgs.nixlore.dev>
References: <464886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464886/commits/a68b2cbfb8e05b659dbfaa551e5117764b5a8d24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build doesn't accept `--attr=<attribute>` as a valid way to
build a specific attribute; it needs to be passed without the
equal sign, as two separate arguments.

(cherry picked from commit 708b85accaf955f3f4314efaf4d122d2991399d5)
---
 nixos/modules/services/system/self-deploy.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index bde3ac811569..49ef1d8c57b9 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -179,10 +179,16 @@ in
         ${gitWithRepo} checkout FETCH_HEAD
 
         nix-build${renderNixArgs cfg.nixArgs} ${
-          lib.cli.toCommandLineShellGNU { } {
-            attr = cfg.nixAttribute;
-            out-link = outPath;
-          }
+          lib.cli.toCommandLineShell
+            (optionName: {
+              option = "--${optionName}";
+              sep = null;
+              explicitBool = false;
+            })
+            {
+              attr = cfg.nixAttribute;
+              out-link = outPath;
+            }
         } ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"}
 
         ${lib.optionalString (
