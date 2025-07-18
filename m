From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_91: mark broken on darwin
Date: Fri, 18 Jul 2025 16:11:10 +0000
Message-ID: <426430.patch.3bf5d32898a4@nixpkgs.nixlore.dev>
In-Reply-To: <426430@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430/commits/3bf5d32898a4c1657306f4aa14fbd71cf95cff35
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has been failing to build on darwin since 2024-12
---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 6a3fd947024a..15be0a350b0d 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -200,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
       lostnet
       catap
     ];
-    broken = stdenv.hostPlatform.isDarwin && versionAtLeast version "115"; # Requires SDK 13.3 (see #242666).
+    broken = stdenv.hostPlatform.isDarwin; # 91 is broken, >=115 requires SDK 13.3 (see #242666).
     platforms = platforms.unix;
   };
 })
