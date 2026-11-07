From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/90] iptables: unconditionalize patch
Date: Sat, 07 Nov 2026 22:41:34 +0000
Message-ID: <584726.patch.b54a9db57be3@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/b54a9db57be397c2ba480d347dc74759ec22a4d3
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptables/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/iptables/package.nix b/pkgs/by-name/ip/iptables/package.nix
index bcd4fdb9668a..1662487904f8 100644
--- a/pkgs/by-name/ip/iptables/package.nix
+++ b/pkgs/by-name/ip/iptables/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # Fix build with linux-headers 7.3
-  patches = lib.optionals stdenv.hostPlatform.isAarch64 [
+  patches = [
     (fetchpatch {
       url = "https://lore.kernel.org/netfilter-devel/20261024135509.4097035-1-yegorslists@googlemail.com/raw";
       hash = "sha256-SYL0oqQObaQz03jriWbSckmGL2LwCUV4our0W4TmCus=";
