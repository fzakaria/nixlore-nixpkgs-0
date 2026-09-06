From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formats/java-properties: expose as `format`
Date: Sun, 06 Sep 2026 11:10:22 +0000
Message-ID: <560493.patch.1d076f1a803a@nixpkgs.nixlore.dev>
In-Reply-To: <560493@nixpkgs.nixlore.dev>
References: <560493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560493/commits/1d076f1a803a32429644cf6c37fab386cd34f422
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix                         | 4 +---
 pkgs/pkgs-lib/formats/java-properties/default.nix | 2 +-
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 7d32e16b00b1..7320f4863ec2 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -100,9 +100,7 @@ optionalAttrs allowAliases aliases
   iniWithGlobalSection =
     (import ./formats/ini-with-global-section/default.nix { inherit lib pkgs; }).format;
 
-  inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
-    javaProperties
-    ;
+  javaProperties = (import ./formats/java-properties/default.nix { inherit lib pkgs; }).format;
 
   json = (import ./formats/json/default.nix { inherit lib pkgs; }).format;
 
diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
index 27ecdfec0dfe..7debd7954986 100644
--- a/pkgs/pkgs-lib/formats/java-properties/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/default.nix
@@ -13,7 +13,7 @@ let
     ;
 in
 {
-  javaProperties =
+  format =
     {
       comment ? "Generated with Nix",
       boolToString ? lib.boolToString,
