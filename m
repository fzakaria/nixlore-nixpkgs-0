From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] age-plugin-se: disable SwiftPM install phase
Date: Sun, 30 Aug 2026 03:43:18 +0000
Message-ID: <557896.patch.abd5659830f2@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/abd5659830f25848e01d8ef50b2a0a36b1d4a51b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

age-plugin-se expects to rely on the install phase defined in its
`Makefile`.
---
 pkgs/by-name/ag/age-plugin-se/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index f15699e2ddde..8022834d8b60 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     "RELEASE=1"
   ];
 
+  dontUseSwiftpmInstall = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
