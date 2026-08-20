From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_replaceVarsWith:_make_pname=E2=89=88name?=
Date: Thu, 20 Aug 2026 22:56:56 +0000
Message-ID: <554845.patch.6a03c49d25b2@nixpkgs.nixlore.dev>
In-Reply-To: <554845@nixpkgs.nixlore.dev>
References: <554845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554845/commits/6a03c49d25b2c03bc00a516ff24ce938529d46c9
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would make changing from name to pname, and setting version on some
uses of replaceVarsWith produce the same binary name, which would make
staging not break, if such changes were to be applied.

And if I understood https://github.com/NixOS/nixpkgs/issues/485742
correctly, it's desired to set pname + version for all packages.

Although I'm not exactly sure if this is wanted as is.
---
 pkgs/build-support/replace-vars/replace-vars-with.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index d4e126157c7f..cae72dcdbb3b 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -122,8 +122,7 @@ in
 
 stdenvNoCC.mkDerivation (
   {
-    name =
-      if (attrs ? pname && attrs ? version) then "${attrs.pname}-${attrs.version}" else baseNameOf src;
+    name = attrs.pname or (baseNameOf src);
   }
   // optionalAttrs
   // forcedAttrs
