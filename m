From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aapt: set for x86_64-linux
Date: Fri, 21 Nov 2025 23:37:20 +0000
Message-ID: <463877.patch.29ef0be5c7c9@nixpkgs.nixlore.dev>
In-Reply-To: <463877@nixpkgs.nixlore.dev>
References: <463877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463877/commits/29ef0be5c7c9cb8a9aec7df1e73431dcf20d8fd1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aapt/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
index c7767eebe559..7fa35b3f3942 100644
--- a/pkgs/by-name/aa/aapt/package.nix
+++ b/pkgs/by-name/aa/aapt/package.nix
@@ -52,11 +52,7 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ linsui ];
     teams = [ lib.teams.android ];
-    platforms = lib.platforms.unix;
-    badPlatforms = [
-      # The linux executable only supports x86_64
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
