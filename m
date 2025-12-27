From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shokofin: add test
Date: Sat, 27 Dec 2025 18:11:32 +0000
Message-ID: <474610.patch.0e03079ab0ac@nixpkgs.nixlore.dev>
In-Reply-To: <474610@nixpkgs.nixlore.dev>
References: <474610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474610/commits/0e03079ab0ac788fb8ce99d847bdc1411818be29
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/shoko.nix                | 14 ++++++++++++++
 pkgs/by-name/sh/shokofin/package.nix | 25 +++++++++++++++----------
 2 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
index 2d464d45d8ab..ed6b9c207d2a 100644
--- a/nixos/tests/shoko.nix
+++ b/nixos/tests/shoko.nix
@@ -6,10 +6,24 @@
     services.shoko.enable = true;
   };
 
+  nodes.machine2 =
+    { pkgs, ... }:
+
+    {
+      services.shoko = {
+        enable = true;
+        plugins = [ pkgs.shokofin ];
+      };
+    };
+
   testScript = ''
     machine.wait_for_unit("shoko.service")
     machine.wait_for_open_port(8111)
     machine.succeed("curl --fail http://localhost:8111")
+
+    machine2.wait_for_unit("shoko.service")
+    machine2.wait_for_open_port(8111)
+    machine2.succeed("curl --fail http://localhost:8111")
   '';
 
   meta.maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/sh/shokofin/package.nix b/pkgs/by-name/sh/shokofin/package.nix
index 84bb7d4c5faf..1dbf5b47b507 100644
--- a/pkgs/by-name/sh/shokofin/package.nix
+++ b/pkgs/by-name/sh/shokofin/package.nix
@@ -9,6 +9,7 @@
   dotnet-aspnetcore_9,
   nix-update-script,
   _experimental-update-script-combinators,
+  nixosTests,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -31,16 +32,20 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ ];
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence [
-    (nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        ''v([0-9]+\.[0-9]+\.[0-9]+).*''
-        "--src-only"
-      ];
-    })
-    finalAttrs.passthru.fetch-deps
-  ];
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          ''v([0-9]+\.[0-9]+\.[0-9]+).*''
+          "--src-only"
+        ];
+      })
+      finalAttrs.passthru.fetch-deps
+    ];
+
+    tests = { inherit (nixosTests) shoko; };
+  };
 
   meta = {
     homepage = "https://github.com/ShokoAnime/Shokofin";
