From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: fix darwin build
Date: Wed, 27 May 2026 18:55:36 +0000
Message-ID: <524962.patch.3a86ce673d4a@nixpkgs.nixlore.dev>
In-Reply-To: <524962@nixpkgs.nixlore.dev>
References: <524962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524962/commits/3a86ce673d4a245803c71c833016a823f95c5622
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index d0d2314ed177..3a989632150c 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -74,8 +74,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     apple-sdk_15
   ];
 
-  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui/runtime_shaders" ];
-
   doCheck = false; # there aren't any tests
 
   env.OPENSSL_NO_VENDOR = true;
