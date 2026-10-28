From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owofetch: add ambossmann as maintainer, use finalAttrs
Date: Wed, 28 Oct 2026 11:53:57 +0000
Message-ID: <580022.patch.10dd0a766cd8@nixpkgs.nixlore.dev>
In-Reply-To: <580022@nixpkgs.nixlore.dev>
References: <580022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580022/commits/10dd0a766cd8513c8bd5acfab67bbc861ba56718
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owofetch/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ow/owofetch/package.nix b/pkgs/by-name/ow/owofetch/package.nix
index c7f44358c8e4..148da1f0729a 100644
--- a/pkgs/by-name/ow/owofetch/package.nix
+++ b/pkgs/by-name/ow/owofetch/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  stdenvNoCC,
   rustPlatform,
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "owofetch";
 
   version = "0.3.1";
@@ -13,8 +12,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "netthier";
     repo = "owofetch-rs";
-    rev = "v${version}";
-    sha256 = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
   };
 
   cargoHash = "sha256-0ON1h8+ruLOvBR7Q/hOIW6j+BjfPAAuYA2wrUYj59Ow=";
@@ -24,7 +23,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/netthier/owofetch-rs";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.x86_64;
-    maintainers = with lib.maintainers; [ nullishamy ];
+    maintainers = with lib.maintainers; [
+      nullishamy
+      ambossmann
+    ];
     mainProgram = "owofetch";
   };
-}
+})
