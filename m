From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] darwin.removefile: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:56 +0000
Message-ID: <508474.patch.03b82c06f1a2@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/03b82c06f1a28f7d4a337ac872e9f2dc93d4cc25
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/re/removefile/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/re/removefile/package.nix b/pkgs/os-specific/darwin/by-name/re/removefile/package.nix
index 2ece68a526a2..ceec34652880 100644
--- a/pkgs/os-specific/darwin/by-name/re/removefile/package.nix
+++ b/pkgs/os-specific/darwin/by-name/re/removefile/package.nix
@@ -1,12 +1,9 @@
 {
-  apple-sdk,
   mkAppleDerivation,
   stdenvNoCC,
 }:
 
 let
-  xnu = apple-sdk.sourceRelease "xnu";
-
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "removefile-deps-private-headers";
 
