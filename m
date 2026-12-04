From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schleuder: restrict meta.platforms to linux
Date: Fri, 04 Dec 2026 06:36:11 +0000
Message-ID: <597363.patch.94babcd439da@nixpkgs.nixlore.dev>
In-Reply-To: <597363@nixpkgs.nixlore.dev>
References: <597363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597363/commits/94babcd439da72ddb1c31824135a6395b6635319
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/sc/schleuder/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schleuder/package.nix b/pkgs/by-name/sc/schleuder/package.nix
index 26ac51ddeedf..6581552cf484 100644
--- a/pkgs/by-name/sc/schleuder/package.nix
+++ b/pkgs/by-name/sc/schleuder/package.nix
@@ -2,7 +2,6 @@
   lib,
   bundlerApp,
   ruby,
-  stdenv,
   bundlerUpdateScript,
   nixosTests,
 }:
@@ -25,7 +24,6 @@ bundlerApp {
   };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Encrypting mailing list manager with remailing-capabilities";
     longDescription = ''
       Schleuder is a group's email-gateway: subscribers can exchange
@@ -35,5 +33,6 @@ bundlerApp {
     homepage = "https://schleuder.org";
     changelog = "https://0xacab.org/schleuder/schleuder/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
   };
 }
