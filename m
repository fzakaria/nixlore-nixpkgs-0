From: "Galen Huntington" <galen.huntington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] units: Fix build error with GCC 15
Date: Fri, 02 Jan 2026 07:05:46 +0000
Message-ID: <476148.patch.490da2731057@nixpkgs.nixlore.dev>
In-Reply-To: <476148@nixpkgs.nixlore.dev>
References: <476148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476148/commits/490da2731057c548a3ff12a4af915269a5544f6b
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/units/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index bea3a448ed0b..6cdc6a276af6 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HlAsTt+s8gspKEcWxy5d21GklaI2XXsD55YElMSgyQI=";
   };
 
+  # Until upstream updates their code to work with GCC 15.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   outputs = [
     "out"
     "info"
@@ -71,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = with lib.licenses; [ gpl3Plus ];
     mainProgram = "units";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ galen ];
     platforms = lib.platforms.all;
   };
 })
