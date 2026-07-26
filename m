From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale{,-gitops-pusher}: modernize
Date: Sun, 26 Jul 2026 20:43:38 +0000
Message-ID: <546057.patch.12f8c34af440@nixpkgs.nixlore.dev>
In-Reply-To: <546057@nixpkgs.nixlore.dev>
References: <546057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546057/commits/12f8c34af4407fab4508115288666fa210442cfe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ta/tailscale-gitops-pusher/package.nix    | 25 +++++++------------
 pkgs/by-name/ta/tailscale/package.nix         |  3 ++-
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
index e8821359fff2..71b3bbd23b60 100644
--- a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
+++ b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
@@ -6,30 +6,23 @@
 
 buildGoModule {
   pname = "tailscale-gitops-pusher";
-  inherit (tailscale) version;
+  __structuredAttrs = true;
 
   # It's hosted in the `tailscale` monorepo.
-  inherit (tailscale) src vendorHash;
-
-  env = {
-    inherit (tailscale) CGO_ENABLED;
-  };
+  inherit (tailscale)
+    version
+    src
+    vendorHash
+    ldflags
+    env
+    ;
 
   subPackages = [
     "cmd/gitops-pusher"
   ];
 
-  ldflags = [
-    "-w"
-    "-s"
-    "-X tailscale.com/version.longStamp=${tailscale.version}"
-    "-X tailscale.com/version.shortStamp=${tailscale.version}"
-  ];
-
-  meta = {
-    homepage = "https://tailscale.com";
+  meta = (tailscale.meta or { }) // {
     description = "Allows users to use a GitOps flow for managing Tailscale ACLs";
-    license = lib.licenses.bsd3;
     mainProgram = "gitops-pusher";
     maintainers = with lib.maintainers; [
       e1mo
diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 502f4e641716..126807873c48 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
   pname = "tailscale";
   version = "1.98.9";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "derper"
@@ -64,7 +66,6 @@ buildGoModule (finalAttrs: {
   ];
 
   ldflags = [
-    "-w"
     "-s"
     "-X tailscale.com/version.longStamp=${finalAttrs.version}"
     "-X tailscale.com/version.shortStamp=${finalAttrs.version}"
