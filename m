From: "Olivier Bitter" <olibitter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homepage-dashboard: prefix path
Date: Sat, 18 Oct 2025 20:24:10 +0000
Message-ID: <453314.patch.d21cad5e6291@nixpkgs.nixlore.dev>
In-Reply-To: <453314@nixpkgs.nixlore.dev>
References: <453314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453314/commits/d21cad5e6291f86ac458fdd75534feee0c2d725e
X-GitHub-Login: zenoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By prefixing path we keep implicit binaries such as 'df'
in path which are needed for displaying the 'disk' usage
in the resources widget.
---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index a8aee6571366..495f99d32624 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default HOMEPAGE_CONFIG_DIR /var/lib/homepage-dashboard \
       --set-default NIXPKGS_HOMEPAGE_CACHE_DIR /var/cache/homepage-dashboard \
       --add-flags "$out/share/homepage/server.js" \
-      --set PATH "${lib.makeBinPath [ unixtools.ping ]}"
+      --prefix PATH : "${lib.makeBinPath [ unixtools.ping ]}"
 
     ${if enableLocalIcons then installLocalIcons else ""}
 
