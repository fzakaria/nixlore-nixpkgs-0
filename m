From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/38] djbdns: fix build with GCC15
Date: Wed, 06 May 2026 22:22:43 +0000
Message-ID: <517462.patch.9970e823e738@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/9970e823e738c8aebb6a2c7c2ae4b264420ca99b
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djbdns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dj/djbdns/package.nix b/pkgs/by-name/dj/djbdns/package.nix
index 252f240d3019..ac1c987eefd5 100644
--- a/pkgs/by-name/dj/djbdns/package.nix
+++ b/pkgs/by-name/dj/djbdns/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
     ./fix-warnings.patch
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   postPatch = ''
     echo gcc -O2 -include ${glibc.dev}/include/errno.h -std=gnu17 > conf-cc
     echo $out > conf-home
