From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailscale-gitops-pusher: fix build after tailscale 1.88
Date: Thu, 25 Sep 2025 17:26:43 +0000
Message-ID: <446102.patch.052411ad1cd0@nixpkgs.nixlore.dev>
In-Reply-To: <446102@nixpkgs.nixlore.dev>
References: <446102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446102/commits/052411ad1cd09ea5ceeeae66b4e3f69a31b5596b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.25.1 is required.
---
 .../ta/tailscale-gitops-pusher/package.nix    | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
index 16af27b5ef26..dbb0c637efe2 100644
--- a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
+++ b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
@@ -1,16 +1,15 @@
 {
   lib,
   tailscale,
-  buildGo124Module,
+  buildGoModule,
 }:
 
-buildGo124Module {
-  inherit (tailscale)
-    version
-    src
-    vendorHash
-    ;
+buildGoModule {
   pname = "tailscale-gitops-pusher";
+  inherit (tailscale) version;
+
+  # It's hosted in the `tailscale` monorepo.
+  inherit (tailscale) src vendorHash;
 
   env = {
     inherit (tailscale) CGO_ENABLED;
@@ -27,11 +26,11 @@ buildGo124Module {
     "-X tailscale.com/version.shortStamp=${tailscale.version}"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://tailscale.com";
     description = "Allows users to use a GitOps flow for managing Tailscale ACLs";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     mainProgram = "gitops-pusher";
-    teams = [ teams.cyberus ];
+    teams = [ lib.teams.cyberus ];
   };
 }
