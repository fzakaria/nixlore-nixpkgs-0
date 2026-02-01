From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: set __darwinAllowLocalNetworking
Date: Sun, 01 Feb 2026 21:56:22 +0000
Message-ID: <486053.patch.c67a98a94933@nixpkgs.nixlore.dev>
In-Reply-To: <486053@nixpkgs.nixlore.dev>
References: <486053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486053/commits/c67a98a949332f7eee3de83aa17dd0ff46fec91c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on Darwin with sandbox != false.
---
 pkgs/by-name/fl/fleet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 1df30e6a6ceb..10f5fd899183 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -84,6 +84,8 @@ buildGoModule (finalAttrs: {
     versionCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     inherit frontend;
   };
