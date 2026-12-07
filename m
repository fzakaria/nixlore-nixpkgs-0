From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] nettle_3: introduce top-level alias
Date: Mon, 07 Dec 2026 22:57:47 +0000
Message-ID: <598990.patch.e702ef8eee71@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/e702ef8eee71188f951a180b6d605c55ee2dbd22
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225747.8_6aFetbxhacVJH1oP9E5Do3GsjvhLf0Kjoimum-mXc@z>

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed611ebcb855..18a47d3ae9b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5743,8 +5743,9 @@ with pkgs;
         stdenv = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
       };
 
-  nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
+  nettle_3 = import ../development/libraries/nettle { inherit callPackage fetchurl; };
   nettle_4 = import ../development/libraries/nettle/4.nix { inherit callPackage fetchurl; };
+  nettle = nettle_3;
 
   libnghttp2 = nghttp2.lib;
 
