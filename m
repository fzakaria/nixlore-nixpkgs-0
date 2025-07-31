From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] libcamera: fix regression due to library paths change
Date: Thu, 31 Jul 2025 00:44:47 +0000
Message-ID: <429719.patch.86e02ae0a9df@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/86e02ae0a9df9c89bf81bfddb0156fb55033e13b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously reported at https://github.com/NixOS/nixpkgs/issues/351842

It was regressed in libcamera 0.5.1 update, due to ipa modules being moved from /lib/libcamera/ipa_*.so to /lib/libcamera/ipa/ipa_*.so in upstream, here:
https://git.libcamera.org/libcamera/libcamera.git/commit/src/ipa/meson.build?id=37dccb4584346b53b0f39184bb3a71eed9ca8d6c
---
 pkgs/by-name/li/libcamera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index dca021ffbe13..4f05ec01d69b 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    ../src/ipa/ipa-sign-install.sh src/ipa-priv-key.pem $out/lib/libcamera/ipa_*.so
+    ../src/ipa/ipa-sign-install.sh src/ipa-priv-key.pem $out/lib/libcamera/ipa/ipa_*.so
   '';
 
   strictDeps = true;
