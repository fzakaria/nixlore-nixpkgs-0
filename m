From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] azure-cli: merge extension passthru.tests instead of replacing them
Date: Thu, 08 Oct 2026 13:02:08 +0000
Message-ID: <571719.patch.bf4a7ce6230a@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/bf4a7ce6230ad85c10b52524eaee181519bc3920
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extensions setting their own passthru.tests would otherwise drop the
default azWithExtension test.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/az/azure-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index d2dcbe674b93..69a2d734ca9e 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -57,9 +57,14 @@ let
           src = fetchurl { inherit url hash; };
           passthru = {
             updateScript = extensionUpdateScript { inherit pname; };
-            tests.azWithExtension = testAzWithExts [ self ];
           }
-          // args.passthru or { };
+          // args.passthru or { }
+          // {
+            tests = {
+              azWithExtension = testAzWithExts [ self ];
+            }
+            // args.passthru.tests or { };
+          };
           meta = {
             inherit description;
             inherit (azure-cli.meta) platforms maintainers;
