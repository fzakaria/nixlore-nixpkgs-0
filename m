From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tailscale: share the vendored modules with the go-* tests
Date: Wed, 04 Nov 2026 00:22:58 +0000
Message-ID: <582917.patch.ad208a65f5f5@nixpkgs.nixlore.dev>
In-Reply-To: <582917@nixpkgs.nixlore.dev>
References: <582917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582917/commits/ad208a65f5f58ecb0ed3b50504ed69b9ee5484d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each go-* test derivation overrides pname, and buildGoModule names its
goModules fixed-output derivation after the pname. So every test group
fetched its own, otherwise identical, copy of the vendored modules.
Inherit the package's goModules instead, so that all 19 groups use one.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit b0f19a9bff7469d8006d855a8883418eb25c1dea)
---
 pkgs/by-name/ta/tailscale/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 3bb71bca9c37..a2e18521dea6 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -273,6 +273,7 @@ buildGo127Module (finalAttrs: {
           old:
           {
             pname = "${old.pname}-go-tests-${name}";
+            inherit (finalAttrs) goModules;
             outputs = [ "out" ];
             dontBuild = true;
             doCheck = true;
