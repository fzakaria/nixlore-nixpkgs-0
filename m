From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ustream-ssl-mbedtls: use mbedtls 3
Date: Wed, 06 May 2026 20:19:16 +0000
Message-ID: <517426.patch.782c3cd83f15@nixpkgs.nixlore.dev>
In-Reply-To: <517426@nixpkgs.nixlore.dev>
References: <517426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517426/commits/782c3cd83f157b11a7ce9392c31152c9e92e2a56
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenWRT themself uses 3:
https://github.com/openwrt/openwrt/blob/openwrt-25.12/package/libs/mbedtls/Makefile#L11
https://github.com/openwrt/openwrt/blob/openwrt-25.12/package/libs/ustream-ssl/Makefile#L44
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 947fcf6bc63e..16ad0721ee95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6070,7 +6070,7 @@ with pkgs;
   ustream-ssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = openssl; };
 
   ustream-ssl-mbedtls = callPackage ../development/libraries/ustream-ssl {
-    ssl_implementation = mbedtls_2;
+    ssl_implementation = mbedtls;
   };
 
   # Make bdb5 the default as it is the last release under the custom
