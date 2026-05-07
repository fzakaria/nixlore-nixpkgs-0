From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plover.dev: aliase to plover_4
Date: Thu, 07 May 2026 08:55:30 +0000
Message-ID: <517601.patch.6b416655a3d2@nixpkgs.nixlore.dev>
In-Reply-To: <517601@nixpkgs.nixlore.dev>
References: <517601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517601/commits/6b416655a3d2f19dc9cfac8ceeaa4d8265829ef1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plover/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
index 8753ebb0316c..8daff71626ed 100644
--- a/pkgs/by-name/pl/plover/package.nix
+++ b/pkgs/by-name/pl/plover/package.nix
@@ -3,7 +3,7 @@
   config,
   python3Packages,
   # For aliases
-  plover,
+  plover_4,
 }:
 python3Packages.toPythonApplication python3Packages.plover
 # Aliases to now-dropped plover.stable and plover.dev
@@ -11,7 +11,8 @@ python3Packages.toPythonApplication python3Packages.plover
 # TODO(@ShamrockLee): remove after Nixpkgs 25.11 EOL
 // lib.optionalAttrs (config.allowAliases && !(lib.oldestSupportedReleaseIsAtLeast 2605)) {
   dev =
-    lib.throwIf (lib.oldestSupportedReleaseIsAtLeast 2511) "plover.dev was renamed. Use plover instead."
-      plover; # Added 2026-04-26
+    lib.throwIf (lib.oldestSupportedReleaseIsAtLeast 2511)
+      "plover.dev was renamed. Use plover, plover_5, or plover_4 instead."
+      plover_4; # Added 2026-05-07
   stable = throw "plover.stable was renamed. Use plover instead."; # Added 2022-06-05; updated 2026-04-26
 }
