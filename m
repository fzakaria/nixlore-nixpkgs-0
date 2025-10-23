From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php82Extensions.dom: fix build with libxml 2.15.0
Date: Thu, 23 Oct 2025 12:36:43 +0000
Message-ID: <454879.patch.1f6186dd9ad4@nixpkgs.nixlore.dev>
In-Reply-To: <454879@nixpkgs.nixlore.dev>
References: <454879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454879/commits/1f6186dd9ad4b8836553db163e25ae6ffe39a10f
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 2e3fe3d68310..fd753977bf87 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -447,14 +447,25 @@ lib.makeScope pkgs.newScope (
               configureFlags = [
                 "--enable-dom"
               ];
-              patches = lib.optionals (lib.versionAtLeast php.version "8.4") [
-                # Fix build of ext-dom.
-                # https://github.com/php/php-src/pull/20023 (will be part of 8.4.14)
-                (fetchpatch {
-                  url = "https://github.com/php/php-src/commit/4fe040290da2822c70d3b60d30a2c1256264735d.patch";
-                  hash = "sha256-hCs59X5gCApXMjU9dKEtgdTJBHYq3BcKr9tlQjRCTIA=";
-                })
-              ];
+              patches =
+                lib.optionals (lib.versionAtLeast php.version "8.4") [
+                  # Fix build of ext-dom.
+                  # https://github.com/php/php-src/pull/20023 (will be part of 8.4.14)
+                  (fetchpatch {
+                    url = "https://github.com/php/php-src/commit/4fe040290da2822c70d3b60d30a2c1256264735d.patch";
+                    hash = "sha256-hCs59X5gCApXMjU9dKEtgdTJBHYq3BcKr9tlQjRCTIA=";
+                  })
+                ]
+                ++ lib.optionals (lib.versionOlder php.version "8.3") [
+                  # Fix gh10234 test with libxml 2.15.0
+                  (fetchpatch {
+                    url = "https://github.com/php/php-src/commit/d6e70e705323a50b616ffee9402245ab97de3e4e.patch";
+                    hash = "sha256-Axu09l3uQ83qe30aDsR+Bt29cJiF4mLknwDyQf94vic=";
+                    includes = [
+                      "ext/dom/tests/gh10234.phpt"
+                    ];
+                  })
+                ];
             }
             {
               name = "enchant";
