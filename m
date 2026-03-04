From: "Krit Dass" <dasskrit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cosmic-ext-applet-clipboard-manager: use finalAttrs
Date: Wed, 04 Mar 2026 21:33:33 +0000
Message-ID: <496706.patch.25aad16c7ab6@nixpkgs.nixlore.dev>
In-Reply-To: <496706@nixpkgs.nixlore.dev>
References: <496706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496706/commits/25aad16c7ab6103946bdec9fcef551d1158fd079
X-GitHub-Login: kritdass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Horu <73709188+HigherOrderLogic@users.noreply.github.com>
---
 .../co/cosmic-ext-applet-clipboard-manager/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
index 7884120c66ef..2e2c561f6678 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-applet-clipboard-manager";
   version = "0-unstable-2026-03-04";
 
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage rec {
 
   postPatch = ''
     substituteInPlace justfile \
-      --replace-warn '`git rev-parse --short HEAD`' '"${version}"'
+      --replace-warn '`git rev-parse --short HEAD`' '"${finalAttrs.version}"'
   '';
 
   dontUseJustBuild = true;
@@ -67,4 +67,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ krit ];
     platforms = platforms.linux;
   };
-}
+})
