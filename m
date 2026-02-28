From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] keyguard: make the build reproducible
Date: Sat, 28 Feb 2026 21:34:29 +0000
Message-ID: <495316.patch.25ce667dc3bc@nixpkgs.nixlore.dev>
In-Reply-To: <495316@nixpkgs.nixlore.dev>
References: <495316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495316/commits/25ce667dc3bccc9aa54a113f5eaee99791248aba
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 15957006d9ba..1f00579ccc8c 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -16,6 +16,7 @@
   libglvnd,
   libxinerama,
   libxrandr,
+  stripJavaArchivesHook,
   writeText,
 }:
 
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     gradle_9
     jetbrains.jdk-no-jcef-21
+    stripJavaArchivesHook
   ];
 
   buildInputs = [
