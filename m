From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2: unconditionalize patch for redefinition error musl
Date: Sun, 12 Oct 2025 17:00:43 +0000
Message-ID: <451397.patch.c43687e298fc@nixpkgs.nixlore.dev>
In-Reply-To: <451397@nixpkgs.nixlore.dev>
References: <451397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451397/commits/c43687e298fc4cca1dc3f6bd5c70ee156b912ec4
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously conditionalized to avoid rebuilds

Also remove the other two patches which are no longer required to build.
---
 pkgs/by-name/ip/iproute2/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index ea44bacf92f2..fd2e5d893031 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -26,20 +26,6 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    (fetchurl {
-      name = "musl-endian.patch";
-      url = "https://lore.kernel.org/netdev/20240712191209.31324-1-contact@hacktivis.me/raw";
-      hash = "sha256-MX+P+PSEh6XlhoWgzZEBlOV9aXhJNd20Gi0fJCcSZ5E=";
-    })
-    (fetchurl {
-      name = "musl-basename.patch";
-      url = "https://lore.kernel.org/netdev/20240804161054.942439-1-dilfridge@gentoo.org/raw";
-      hash = "sha256-47obv6mIn/HO47lt47slpTAFDxiQ3U/voHKzIiIGCTM=";
-    })
-  ]
-  # Temporarily gated to keep rebuild counts under control.
-  # The proper fix (targeted to staging) is done in https://github.com/NixOS/nixpkgs/pull/451397
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
     (fetchurl {
       name = "musl-redefinition.patch";
       url = "https://lore.kernel.org/netdev/20251012124002.296018-1-yureka@cyberchaos.dev/raw";
