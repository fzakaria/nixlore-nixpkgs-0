From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] livekit-cli: modernize
Date: Mon, 26 Jan 2026 12:03:31 +0000
Message-ID: <483965.patch.3f6652af686c@nixpkgs.nixlore.dev>
In-Reply-To: <483965@nixpkgs.nixlore.dev>
References: <483965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483965/commits/3f6652af686c867dbc56c962d8fad0893716e755
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index 468d85ea5db8..ae440132a8b2 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -2,16 +2,18 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  testers,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "livekit-cli";
   version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZxMqZIkJzI/FeuCbBr9H+2bDNmPKjNEW8LFcuaO3Lfs=";
   };
 
@@ -19,6 +21,9 @@ buildGoModule rec {
 
   subPackages = [ "cmd/lk" ];
 
+  passthru.updateScript = nix-update-script { };
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
   meta = {
     description = "Command line interface to LiveKit";
     homepage = "https://livekit.io/";
@@ -26,4 +31,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ mgdelacroix ];
     mainProgram = "lk";
   };
-}
+})
