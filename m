From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_sif:_fix_updateScript_to_pick_a_0-unstable-?= =?utf-8?q?=E2=80=A6_version?=
Date: Fri, 13 Feb 2026 01:19:34 +0000
Message-ID: <489977.patch.925c5c9790f3@nixpkgs.nixlore.dev>
In-Reply-To: <489977@nixpkgs.nixlore.dev>
References: <489977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489977/commits/925c5c9790f37b5645701876ac08d36bcdd94d68
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had to swap to rev
---
 pkgs/by-name/si/sif/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 0f8fb115b3d6..7d965821bfd6 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -12,7 +12,7 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    tag = "automated-release-af53185";
+    rev = "af531850dc7fa37bcff2de4d88c4254776ba4afe";
     hash = "sha256-hXFWqAAhkfTiiel5JKi0GOcY+Q1TLhJWZIJTaWlGthk=";
   };
 
@@ -30,7 +30,12 @@ buildGoModule {
   # network-dependent tests
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
 
   meta = {
     description = "Modular pentesting toolkit written in Go";
