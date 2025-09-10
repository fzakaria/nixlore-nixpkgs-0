From: "Michael Stahnke" <stahnke@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dysk: Enable all platforms
Date: Wed, 10 Sep 2025 21:26:56 +0000
Message-ID: <441895.patch.c27fccfeb97c@nixpkgs.nixlore.dev>
In-Reply-To: <441895@nixpkgs.nixlore.dev>
References: <441895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441895/commits/c27fccfeb97c1dfd9f8ff6f7e9c4cc6d03e50eb9
X-GitHub-Login: stahnma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, dysk was restricted to Linux platforms (probably due to an upstream
issue). This has since been resolved and works perfectly fine on Darwin
platforms as well. This change enables platforms.all.

Signed-off-by: Michael Stahnke <stahnma@websages.com>
---
 pkgs/by-name/dy/dysk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 0ed880346f7a..8d4d91b017ed 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -37,6 +37,6 @@ rustPlatform.buildRustPackage rec {
       koral
     ];
     mainProgram = "dysk";
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
