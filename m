From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gotosocial: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:21 +0000
Message-ID: <557134.patch.5feadcc7418b@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/5feadcc7418b5ddd98a3be58b601e5598a9c8525
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gotosocial appears to build fine with this unpinned. originally pinned
in 0011f508688898d6e1319c9fd423b38c9c3ce17c.
---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 340c18e2c08e..07b2455c1e61 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGo125Module,
+  buildGoModule,
   fetchFromCodeberg,
   fetchYarnDeps,
   nodejs,
@@ -21,7 +21,7 @@
   # See: https://docs.gotosocial.org/en/latest/advanced/builds/nowasm/
   withWasm ? stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64,
 }:
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gotosocial";
   version = "0.22.1";
 
