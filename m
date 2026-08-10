From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/config: remove types.uniq from {fetchedSourceNameDefault,recursionMode}
Date: Mon, 10 Aug 2026 18:35:48 +0000
Message-ID: <551224.patch.6754b3473a7a@nixpkgs.nixlore.dev>
In-Reply-To: <551224@nixpkgs.nixlore.dev>
References: <551224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551224/commits/6754b3473a7a67f5f9d6dc72652d897807121f8e
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index e900b41da631..1e776f3e8774 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -95,13 +95,11 @@ let
     };
 
     fetchedSourceNameDefault = mkOption {
-      type = types.uniq (
-        types.enum [
-          "source"
-          "versioned"
-          "full"
-        ]
-      );
+      type = types.enum [
+        "source"
+        "versioned"
+        "full"
+      ];
       default = "source";
       description = ''
         This controls the default derivation `name` attribute set by the
@@ -422,13 +420,11 @@ let
     };
 
     recursionMode = mkOption {
-      type = types.uniq (
-        types.enum [
-          "hydra"
-          "eval"
-          "search"
-        ]
-      );
+      type = types.enum [
+        "hydra"
+        "eval"
+        "search"
+      ];
       default = "eval";
       description = ''
         In which way to recurse through Nixpkgs. In most cases you want keep this as the default.
