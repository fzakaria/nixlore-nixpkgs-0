From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsidp: add nix-update-script
Date: Thu, 30 Oct 2025 14:55:04 +0000
Message-ID: <457010.patch.55a822390479@nixpkgs.nixlore.dev>
In-Reply-To: <457010@nixpkgs.nixlore.dev>
References: <457010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457010/commits/55a822390479a6fb3a946debe9fefcdd9bd72765
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsidp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ts/tsidp/package.nix b/pkgs/by-name/ts/tsidp/package.nix
index 478ea36e3cc9..5861a235bd75 100644
--- a/pkgs/by-name/ts/tsidp/package.nix
+++ b/pkgs/by-name/ts/tsidp/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "tsidp";
@@ -16,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-iBy+osK+2LdkTzXhrkSaB6nWpUCpr8VkxJTtcfVCFuw=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/tailscale/tsidp";
     changelog = "https://github.com/tailscale/tsidp/releases/tag/v${finalAttrs.version}";
