From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] php.extensions.wikidiff2: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:54 +0000
Message-ID: <590531.patch.2a1081f464bb@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/2a1081f464bb400627b0cb3e0011e61942e779ab
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/wikidiff2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
index 4d1df70e3e30..893ffa0af67c 100644
--- a/pkgs/development/php-packages/wikidiff2/default.nix
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -7,14 +7,14 @@
   libthai,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "wikidiff2";
   version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-wikidiff2";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-rBVwqeNioLXOd6Tr2I/Jw8phL7nYsWseYwk+lZDH2tw=";
   };
 
@@ -28,4 +28,4 @@ buildPecl rec {
     homepage = "https://www.mediawiki.org/wiki/Wikidiff2";
     maintainers = with lib.maintainers; [ georgyo ];
   };
-}
+})
