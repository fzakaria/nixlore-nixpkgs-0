From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pdnsd: move CPPFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:46:51 +0000
Message-ID: <492209.patch.44de917dcf8f@nixpkgs.nixlore.dev>
In-Reply-To: <492209@nixpkgs.nixlore.dev>
References: <492209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492209/commits/44de917dcf8ffed9e69b4d5d4549fb7efdb2777a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdnsd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdnsd/package.nix b/pkgs/by-name/pd/pdnsd/package.nix
index 34d4c93f8272..ab2f7690280d 100644
--- a/pkgs/by-name/pd/pdnsd/package.nix
+++ b/pkgs/by-name/pd/pdnsd/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--enable-ipv6" ];
 
   # fix ipv6 on darwin
-  CPPFLAGS = "-D__APPLE_USE_RFC_3542";
+  env.CPPFLAGS = "-D__APPLE_USE_RFC_3542";
 
   meta = {
     description = "Permanent DNS caching";
