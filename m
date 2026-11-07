From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] docker-compose: disable compose-relay build
Date: Sat, 07 Nov 2026 17:48:25 +0000
Message-ID: <584605.patch.8612c8e68d14@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/8612c8e68d1468616692e7e22db007e884781e9c
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63bf69e757227faebb3a182a88c91595af38185e)
---
 pkgs/by-name/do/docker-compose/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index 19c723e982c0..95760ef99c77 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -32,6 +32,12 @@ buildGoModule (finalAttrs: {
 
   doCheck = false;
   doInstallCheck = true;
+  excludedPackages = [
+    # New module `compose-relay` introduced in this release.
+    # Compiling compose-relay is unnecessary for `docker-compose`, hence the exclusion.
+    # See [the compose-relay README](https://github.com/docker/compose/blob/524a36d2cf2deaf9eed1c3671d7cb93f07671b48/relay/README.md).
+    "relay"
+  ];
   installPhase = ''
     runHook preInstall
     install -D $GOPATH/bin/cmd $out/libexec/docker/cli-plugins/docker-compose
