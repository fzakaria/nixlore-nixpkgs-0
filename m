From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vapor: update to 4.115.1 and use tag pattern
Date: Sat, 06 Sep 2025 00:34:01 +0000
Message-ID: <440549.patch.a75bf5ffce68@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/a75bf5ffce68fb457649904a52de69d2841edb64
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to latest release 4.115.1 as suggested by @JohnRTitor
- Change from rev hash to tag = finalAttrs.version pattern
- Update hash for new version

Addresses: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2329466058
---
 pkgs/by-name/va/vapor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index 8b62ab893aac..743920bc226a 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vapor";
-  version = "4.105.0";
+  version = "4.115.1";
 
   src = fetchFromGitHub {
     owner = "vapor";
     repo = "vapor";
-    rev = "7aa836b77626bf07e71d5f50b9ad87cbe439ed81";
-    hash = "sha256-AyuxnJFUoo+l5xOCyXl74dh/WzH9TiZmNLzPAT0P7uM=";
+    tag = finalAttrs.version;
+    hash = "sha256-mOTZucGKOCjNghdGC3H7g5Kwjgn9DTn7mI6Q91Oitis=";
   };
 
   dontBuild = true;
