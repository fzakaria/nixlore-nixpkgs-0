From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pkgsStatic.ovn: add openssl to check deps
Date: Fri, 12 Sep 2025 02:26:00 +0000
Message-ID: <442257.patch.18f2b735d37f@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/18f2b735d37f70f56b8d5e34afcd9c00776b9379
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl is used to generate certificates for test services.
---
 pkgs/by-name/ov/ovn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index f73fccecb873..867fb1a5ae04 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   nativeCheckInputs = [
+    openssl # used to generate certificates used for test services
     procps
   ];
 
