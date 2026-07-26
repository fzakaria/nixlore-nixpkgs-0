From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] minimal-bootstrap/derivationWithMeta: only list removed attribute names once
Date: Sun, 26 Jul 2026 21:16:04 +0000
Message-ID: <546067.patch.07e98119ac23@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/07e98119ac23580c22520d6e3153144b66d5eb8b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/utils.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index 1a25c5a91695..076dcf8354be 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -20,6 +20,12 @@ rec {
   };
 
   derivationWithMeta =
+    let
+      removedAttributeNames = [
+        "meta"
+        "passthru"
+      ];
+    in
     attrs:
     let
       passthru = attrs.passthru or { };
@@ -32,10 +38,7 @@ rec {
           name = attrs.name or "${attrs.pname}-${attrs.version}";
         }
         // maybeContentAddressed
-        // (removeAttrs attrs [
-          "meta"
-          "passthru"
-        ])
+        // (removeAttrs attrs removedAttributeNames)
       );
       passthru' =
         if passthru ? tests then
