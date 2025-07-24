From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-rpi: fix eval on darwin
Date: Thu, 24 Jul 2025 11:20:14 +0000
Message-ID: <428023.patch.172db2e61ceb@nixpkgs.nixlore.dev>
In-Reply-To: <428023@nixpkgs.nixlore.dev>
References: <428023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428023/commits/172db2e61cebf7c26c8ce4d0bb4d946fb93c4ca7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.platforms` should only contain Linux platforms.
---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index db13fbdf2426..ebb02db7ae23 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -43,12 +43,12 @@ lib.overrideDerivation
       extraMeta =
         if (rpiVersion < 3) then
           {
-            platforms = with lib.platforms; arm;
+            platforms = with lib.platforms; lib.intersectLists arm linux;
             hydraPlatforms = [ ];
           }
         else
           {
-            platforms = with lib.platforms; arm ++ aarch64;
+            platforms = with lib.platforms; lib.intersectLists (arm ++ aarch64) linux;
             hydraPlatforms = [ "aarch64-linux" ];
           };
       ignoreConfigErrors = true;
