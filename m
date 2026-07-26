From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] minimal-bootstrap/derivationWithMeta: avoid merging if passthru doesn't have tests
Date: Sun, 26 Jul 2026 21:16:03 +0000
Message-ID: <546067.patch.edfd0da8d1c1@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/edfd0da8d1c1057253bf08504114121e254cfe59
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/utils.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index ef72d3216ed0..1a25c5a91695 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -38,10 +38,13 @@ rec {
         ])
       );
       passthru' =
-        passthru
-        // lib.optionalAttrs (passthru ? tests) {
-          tests = lib.mapAttrs (_: f: f baseDrv) passthru.tests;
-        };
+        if passthru ? tests then
+          passthru
+          // {
+            tests = lib.mapAttrs (_: f: f baseDrv) passthru.tests;
+          }
+        else
+          passthru;
     in
     lib.extendDerivation validity.handled (
       {
