From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Sun, 30 Aug 2026 09:43:45 +0000
Message-ID: <555255.c5467952052@nixpkgs.nixlore.dev>
In-Reply-To: <555255@nixpkgs.nixlore.dev>
References: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255#issuecomment-5467952052
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my use case works with the following patch applied:

```diff
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -192,7 +192,7 @@ let
     in
     buildPackages.runCommand "cabal2nix-${name}"
       {
-        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
+        nativeBuildInputs = [ self.cabal2nix ];
         preferLocalBuild = true;
         allowSubstitutes = false;
         env = {
```

I am not quite sure how this patch affects cross-compilation though.
