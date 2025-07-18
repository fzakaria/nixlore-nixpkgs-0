From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_91: mark broken on darwin
Date: Fri, 18 Jul 2025 18:14:26 +0000
Message-ID: <426452.patch.c5d19f897822@nixpkgs.nixlore.dev>
In-Reply-To: <426452@nixpkgs.nixlore.dev>
References: <426452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426452/commits/c5d19f8978222107d4af5acdafa2a6358ae8458e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been failing to build on darwin since 2024-12

(cherry picked from commit 3bf5d32898a4c1657306f4aa14fbd71cf95cff35)
---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index b500d4dea89c..18d06cdcf92b 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -200,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       lostnet
       catap
     ];
-    broken = stdenv.hostPlatform.isDarwin && versionAtLeast version "115"; # Requires SDK 13.3 (see #242666).
+    broken = stdenv.hostPlatform.isDarwin; # 91 is broken, >=115 requires SDK 13.3 (see #242666).
     platforms = platforms.unix;
   };
 })
