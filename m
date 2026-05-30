From: "fluddsskark" <129863335+fluddsskark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update dethrace package to version 0.11.0
Date: Sat, 30 May 2026 08:12:13 +0000
Message-ID: <525870.patch.1a93669a6c98@nixpkgs.nixlore.dev>
In-Reply-To: <525870@nixpkgs.nixlore.dev>
References: <525870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525870/commits/1a93669a6c98b96d6446447b04f8afcc89d77110
X-GitHub-Login: fluddsskark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dethrace/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix
index 35620afd9a81..20a2138f9ad0 100644
--- a/pkgs/by-name/de/dethrace/package.nix
+++ b/pkgs/by-name/de/dethrace/package.nix
@@ -3,23 +3,23 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  SDL2,
+  SDL3,
   perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dethrace";
-  version = "0.9.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "dethrace-labs";
     repo = "dethrace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+C3NyRLmvXrkZuhLGwIIHFWjXLMpt3srLZCVrxRUlkA=";
+    hash = "sha256-yo5AXLMSEFlWe/BV/At7XL2yJQ9hgcMZfC3hu5KEF8Y=";
     fetchSubmodules = true;
   };
 
-  buildInputs = [ SDL2 ];
+  buildInputs = [ SDL3 ];
   nativeBuildInputs = [
     cmake
     perl
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Reverse engineering the 1997 game Carmageddon";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ astro ];
+    maintainers = with lib.maintainers; [ astro, fluddsskark ];
     mainProgram = "dethrace";
   };
 })
