From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: add updateScript
Date: Thu, 05 Nov 2026 00:57:32 +0000
Message-ID: <583410.patch.fb903ce1f9fb@nixpkgs.nixlore.dev>
In-Reply-To: <583410@nixpkgs.nixlore.dev>
References: <583410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583410/commits/fb903ce1f9fb54b17bafcff3bfd6abd3db00c3c4
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/go/goreleaser/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index be759b9593b9..c9159a730a82 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -7,6 +7,7 @@
   buildPackages,
   testers,
   goreleaser,
+  nix-update-script,
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
@@ -52,10 +53,13 @@ buildGo127Module (finalAttrs: {
         --zsh  <(${emulator} $out/bin/goreleaser completion zsh)
     '';
 
-  passthru.tests.version = testers.testVersion {
-    package = goreleaser;
-    command = "goreleaser -v";
-    inherit (finalAttrs) version;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = goreleaser;
+      command = "goreleaser -v";
+      inherit (finalAttrs) version;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
