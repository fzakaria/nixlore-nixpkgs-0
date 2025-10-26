From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/ncdns: refactor `needsKeygen` expression
Date: Sun, 26 Oct 2025 11:13:24 +0000
Message-ID: <455794.patch.85c7d7e91c7a@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/85c7d7e91c7a66d232324eb80de62aabccafaedf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refactor avoids allocating memory for new datastructures.
---
 nixos/modules/services/networking/ncdns.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index ee3f38f33e2a..4d24192ddc36 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -20,8 +20,8 @@ let
   };
 
   # if all keys are the default value
-  needsKeygen = lib.all lib.id (
-    lib.flip lib.mapAttrsToList cfg.dnssec.keys (n: v: v == lib.getAttr n defaultFiles)
+  needsKeygen = lib.all (n: cfg.dnssec.keys.${n} == defaultFiles.${n}) (
+    builtins.attrNames defaultFiles
   );
 
   mkDefaultAttrs = lib.mapAttrs (_n: v: lib.mkDefault v);
