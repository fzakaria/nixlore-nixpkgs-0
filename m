From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pandora-launcher-unwrapped: fix darwin build
Date: Tue, 22 Sep 2026 13:55:44 +0000
Message-ID: <565858.patch.d6b8d7cb81f9@nixpkgs.nixlore.dev>
In-Reply-To: <565858@nixpkgs.nixlore.dev>
References: <565858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565858/commits/d6b8d7cb81f91ef1530adec376bdc49601ead56e
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a86ce673d4a245803c71c833016a823f95c5622)
---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 456ed37110c6..7a55fa624702 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -76,8 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     apple-sdk_15
   ];
 
-  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui/runtime_shaders" ];
-
   doCheck = false; # there aren't any tests
 
   env.OPENSSL_NO_VENDOR = true;
