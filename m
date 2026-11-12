From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openchronology-server: add passthru.tests
Date: Thu, 12 Nov 2026 06:01:46 +0000
Message-ID: <587041.patch.b99efe51578e@nixpkgs.nixlore.dev>
In-Reply-To: <587041@nixpkgs.nixlore.dev>
References: <587041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587041/commits/b99efe51578e33422d51d1994e39ada842883bb2
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../op/openchronology-server/package.nix      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/op/openchronology-server/package.nix b/pkgs/by-name/op/openchronology-server/package.nix
index e0ed088c84a3..912278f3bd27 100644
--- a/pkgs/by-name/op/openchronology-server/package.nix
+++ b/pkgs/by-name/op/openchronology-server/package.nix
@@ -8,6 +8,9 @@
   makeWrapper,
   nodejs_24,
   nix-update-script,
+  nixosTests,
+  runCommand,
+  jq,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -86,6 +89,25 @@ buildNpmPackage (finalAttrs: {
   passthru = {
     och-convert = callPackage ./och-convert.nix { inherit (finalAttrs) version src; };
     updateScript = nix-update-script { };
+    tests = {
+      nixos = nixosTests.openchronology;
+      # A timeline written as an .och file (SQLite) and read back, its exact time intact.
+      och-convert =
+        runCommand "och-convert-round-trip"
+          {
+            nativeBuildInputs = [
+              finalAttrs.passthru.och-convert
+              jq
+            ];
+          }
+          ''
+            echo '{"format":"openchronology","version":1,"title":"Round trip","description":"","events":[{"id":"a","time":"1/3","metadata":{"title":"A third"}}]}' \
+              | och-convert write timeline.och
+            och-convert read timeline.och > back.json
+            jq -e '.title == "Round trip" and .events[0].time == "1/3" and .events[0].metadata.title == "A third"' back.json
+            touch $out
+          '';
+    };
   };
 
   meta = {
