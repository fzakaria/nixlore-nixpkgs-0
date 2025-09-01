From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: thread cross overlays through custom stdenv
Date: Mon, 01 Sep 2025 22:03:35 +0000
Message-ID: <439351.patch.d9bb1cfa837d@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351/commits/d9bb1cfa837df5695d0f6a2fe7b84487bd925ac2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/custom/default.nix | 2 ++
 pkgs/stdenv/default.nix        | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index b6fefa7c912e..ae0d6a9ed626 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -4,6 +4,7 @@
   crossSystem,
   config,
   overlays,
+  crossOverlays,
 }:
 
 assert crossSystem == localSystem;
@@ -15,6 +16,7 @@ let
       localSystem
       crossSystem
       overlays
+      crossOverlays
       ;
     # Remove config.replaceStdenv to ensure termination.
     config = removeAttrs config [ "replaceStdenv" ];
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 9e573477f290..86eff988d3dd 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -46,7 +46,7 @@ let
 
   stagesCross = import ./cross (commonArgs // { inherit crossOverlays; });
 
-  stagesCustom = import ./custom commonArgs;
+  stagesCustom = import ./custom (commonArgs // { inherit crossOverlays; });
 
 in
 # Select the appropriate stages for the platform `system'.
