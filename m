From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on (aarch64-)darwin
Date: Sat, 12 Sep 2026 13:16:16 +0000
Message-ID: <562481.c5646121330@nixpkgs.nixlore.dev>
In-Reply-To: <562481@nixpkgs.nixlore.dev>
References: <562481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562481#issuecomment-5646121330
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hanging happens earlier than during checking though, so it's still hanging for me.  I used this patch, BTW:
```diff
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -369,7 +369,7 @@ self: super:
         echo "DYLD_INSERT_LIBRARIES=$DYLD_INSERT_LIBRARIES"
       ''
       + (old.preBuild or "");
-    }) super.cachix;
+    }) (dontCheck super.cachix);
 
     # Require /usr/bin/security which breaks sandbox
     http-reverse-proxy = dontCheck super.http-reverse-proxy;
```
