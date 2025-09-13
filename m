From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] homepage-dashboard: add unixtools.ping to wrapper PATH
Date: Sat, 13 Sep 2025 08:48:27 +0000
Message-ID: <442572.patch.4058df754ee6@nixpkgs.nixlore.dev>
In-Reply-To: <442572@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572/commits/4058df754ee65c3b5105245be75ef31437082288
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives homepage access to `ping` so it can be used
when the ping property on a service is configured
---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 1ae2d7dfe1cd..b5f753af768d 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -6,6 +6,7 @@
   pnpm_10,
   python3,
   stdenv,
+  unixtools,
   cctools,
   lib,
   nixosTests,
@@ -89,7 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default PORT 3000 \
       --set-default HOMEPAGE_CONFIG_DIR /var/lib/homepage-dashboard \
       --set-default NIXPKGS_HOMEPAGE_CACHE_DIR /var/cache/homepage-dashboard \
-      --add-flags "$out/share/homepage/server.js"
+      --add-flags "$out/share/homepage/server.js" \
+      --set PATH "${lib.makeBinPath [ unixtools.ping ]}"
 
     ${if enableLocalIcons then installLocalIcons else ""}
 
