From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peppercarrot-fonts: make use of compound licenses instead of deprecated spdx licenses
Date: Wed, 19 Aug 2026 08:08:22 +0000
Message-ID: <554218.patch.c6a48a89cf53@nixpkgs.nixlore.dev>
In-Reply-To: <554218@nixpkgs.nixlore.dev>
References: <554218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554218/commits/c6a48a89cf533ba0b61c449d90aed81966b801a7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pe/peppercarrot-fonts/package.nix | 25 +++----------------
 1 file changed, 3 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/pe/peppercarrot-fonts/package.nix b/pkgs/by-name/pe/peppercarrot-fonts/package.nix
index e041c32ec2b9..8bfd0c6645bd 100644
--- a/pkgs/by-name/pe/peppercarrot-fonts/package.nix
+++ b/pkgs/by-name/pe/peppercarrot-fonts/package.nix
@@ -57,30 +57,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.nim65s ];
     license =
       with lib.licenses;
-      let
-        gpl2font = {
-          deprecated = true;
-          free = true;
-          fullName = "GNU General Public License v2.0 w/Font exception";
-          redistributable = true;
-          shortName = "gpl2font";
-          spdxId = " GPL-2.0-with-font-exception";
-          url = "https://spdx.org/licenses/GPL-2.0-with-font-exception.html";
-        };
-        ofl10 = {
-          deprecated = false;
-          free = true;
-          fullName = "SIL Open Font License 1.0";
-          redistributable = true;
-          shortName = "ofl10";
-          spdxId = "OFL-1.0";
-          url = "https://spdx.org/licenses/OFL-1.0.html";
-        };
-      in
-      [
+      AND [
         asl20
         cc-by-30
-        gpl2font
+        (WITH gpl2 fontException)
+        (WITH gpl3 fontException)
         gpl3
         mplus
         ofl
