From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/59] aliases.nix: be smarter about throw messages
Date: Sat, 02 Aug 2025 07:02:55 +0000
Message-ID: <430298.patch.e103989b1005@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/e103989b1005ee20448ffc637a0264e16d29f24f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e3cc1f13656b..a4e8e6844fa5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -346,11 +346,14 @@ let
 
   makePlasma5Throw =
     name:
-    throw ''
-      The libsForQt5.${name} package and the corresponding top-level ${name} alias have been removed.
-
-      Please explicitly use kdePackages.${name} for the latest Qt 6-based version.
-    '';
+    throw (
+      ''
+        The libsForQt5.${name} package and the corresponding top-level ${name} alias have been removed, as KDE Gear 5 and Plasma 5 have reached end of life.
+      ''
+      + lib.optionalString (kdePackages ? ${name}) ''
+        Please explicitly use kdePackages.${name} for the latest Qt 6-based version.
+      ''
+    );
 
   plasma5Throws = lib.mapAttrs (k: _: makePlasma5Throw k) deprecatedPlasma5Packages;
 
