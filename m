From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djbdns: fix build with gcc15
Date: Sun, 11 Jan 2026 04:35:08 +0000
Message-ID: <478924.patch.cf909cc109dc@nixpkgs.nixlore.dev>
In-Reply-To: <478924@nixpkgs.nixlore.dev>
References: <478924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478924/commits/cf909cc109dcb59fe393cb730ed4298075ce8e10
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djbdns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dj/djbdns/package.nix b/pkgs/by-name/dj/djbdns/package.nix
index 672ea0928e5f..252f240d3019 100644
--- a/pkgs/by-name/dj/djbdns/package.nix
+++ b/pkgs/by-name/dj/djbdns/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
-    echo gcc -O2 -include ${glibc.dev}/include/errno.h > conf-cc
+    echo gcc -O2 -include ${glibc.dev}/include/errno.h -std=gnu17 > conf-cc
     echo $out > conf-home
     # djbdns ships with an outdated list of root servers
     awk '/^.?.ROOT-SERVERS.NET/ { print $4 }' ${dns-root-data}/root.hints > dnsroots.global
