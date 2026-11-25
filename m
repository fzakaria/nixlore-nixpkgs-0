From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] jetbrains.jdk*: explicitly set platform to linux
Date: Wed, 25 Nov 2026 13:10:32 +0000
Message-ID: <593057.patch.047c2a89320b@nixpkgs.nixlore.dev>
In-Reply-To: <593057@nixpkgs.nixlore.dev>
References: <593057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593057/commits/047c2a89320b1c4bd8d8b0a2df0cb5be1ccecec0
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Jetbrains JDK never built under Darwin. This change makes it work with `lib.meta.availableOn`.

(cherry picked from commit 9dc7d746e2b30ce347e5c4cbc54d5ec598e6de02)
---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index 930948a59323..5e72b87b766a 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -233,11 +233,11 @@ jdk.overrideAttrs (oldAttrs: {
       your own risk.
     '';
     homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
-    inherit (jdk.meta) license platforms mainProgram;
+    inherit (jdk.meta) license mainProgram;
     maintainers = with lib.maintainers; [
       aoli-al
     ];
 
-    broken = stdenv.hostPlatform.isDarwin;
+    platforms = lib.platforms.linux;
   };
 })
