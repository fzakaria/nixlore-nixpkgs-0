From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: eval error when using `keepDebugInfo`
Date: Tue, 14 Apr 2026 16:46:12 +0000
Message-ID: <509863.c4245638678@nixpkgs.nixlore.dev>
In-Reply-To: <509863@nixpkgs.nixlore.dev>
References: <509863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509863#issuecomment-4245638678
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think actually 968d18045263799811c2ff9e238214bd1f6a2329 is responsible for the stack overflow, and dd770cc211b9de60c5c6bb116f0b01d608661889 is only surfacing that issue. Because checking out 968d18045263799811c2ff9e238214bd1f6a2329 and applying the following patch reproduces the stack-oveflow, while without applying the following patch, it passes the original test case.

```diff
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 971be95e935d..a707edf62b95 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -21,7 +21,7 @@ let
 
   # Wrap the original `mkDerivation` providing extra args to it.
   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
-    mkDerivationSuper (args // f args));
+    (mkDerivationSuper args).overrideAttrs f);
 
   # Wrap the original `mkDerivation` transforming the result.
   overrideMkDerivationResult = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
```
