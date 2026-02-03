From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: set __darwinAllowLocalNetworking
Date: Tue, 03 Feb 2026 00:47:15 +0000
Message-ID: <486438.patch.27b4e9e6e688@nixpkgs.nixlore.dev>
In-Reply-To: <486438@nixpkgs.nixlore.dev>
References: <486438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486438/commits/27b4e9e6e688cac1a7f81890ae96cf93610bd879
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on Darwin with sandbox != false.

(cherry picked from commit c67a98a949332f7eee3de83aa17dd0ff46fec91c)
---
 pkgs/by-name/fl/fleet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 3fad6fde563e..38d301a4a474 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -32,6 +32,8 @@ buildGoModule (finalAttrs: {
     versionCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/fleetdm/fleet";
     changelog = "https://github.com/fleetdm/fleet/releases/tag/fleet-v${finalAttrs.version}";
