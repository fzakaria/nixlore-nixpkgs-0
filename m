From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/61] _1fps: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:44:51 +0000
Message-ID: <447364.patch.e99a7321592f@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/e99a7321592fb8111513a6e1422f04e470f46c5d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1fps/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
index 305b2f3ae821..90fef1a29cbb 100644
--- a/pkgs/by-name/_1/_1fps/package.nix
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   xorg,
   stdenv,
-  apple-sdk_14,
 }:
 buildGoModule rec {
   pname = "1fps";
@@ -25,8 +24,7 @@ buildGoModule rec {
     xorg.libX11
     xorg.libXtst
     xorg.libXi
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_14;
+  ];
 
   meta = {
     description = "Encrypted Screen Sharing";
