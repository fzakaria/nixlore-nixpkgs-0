From: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resholve-utils: Add attr for fixups on the resholved derivation
Date: Wed, 03 Sep 2025 21:54:43 +0000
Message-ID: <439997.patch.9bbf270466e4@nixpkgs.nixlore.dev>
In-Reply-To: <439997@nixpkgs.nixlore.dev>
References: <439997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439997/commits/9bbf270466e43f2d23af34d2fff2c78c1e65c267
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add postFixupResholved attribute to allow fixups on the resholved derivation. This
is useful if referencing the outpath of the resholved derivation is needed.
---
 pkgs/development/misc/resholve/resholve-utils.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index 141d6bb79b47..f58a561c9778 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -232,6 +232,7 @@ rec {
       version,
       passthru ? { },
       solutions,
+      postResholve ? "",
       ...
     }@attrs:
     let
@@ -286,6 +287,8 @@ rec {
         # LOGLEVEL="INFO";
         preFixup = phraseSolutions solutions unresholved;
 
+        postFixup = postResholve;
+
         # don't break the metadata...
         meta = unresholved.meta;
       }
