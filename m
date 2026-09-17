From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: patch ormolu bound to build with 9.14
Date: Thu, 17 Sep 2026 20:27:17 +0000
Message-ID: <564220.c5720774705@nixpkgs.nixlore.dev>
In-Reply-To: <564220@nixpkgs.nixlore.dev>
References: <564220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564220#issuecomment-5720774705
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you verify that the hash doesn't change? 

Yop, and I didn't expect it too, that wasn't the case on other switch-commit-source cases I've encountered 

```
specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
      got: sha256-Eo6UBCgJMNVayVqJkA1J9/4eNQr16xiVPFVy3iFZhbU=
```

> I assume the time stamp or something is different…

Hmm now that you mention it, the time stamp isn't, but the first line is as it contains the rev
https://github.com/haskell/haskell-language-server/commit/cc51a0458cbfcf1e7d5524bde26e84a1f09b5fc1.patch
https://github.com/haskell/haskell-language-server/commit/107d0df544d606db0dab584bfd59319823c8e909.patch

It looks like `filterdiff` removes the header when normalizing the patch 
https://github.com/NixOS/nixpkgs/blob/7d3888776ce62ce55390197b7157aca00bea09f7/pkgs/build-support/fetchpatch/default.nix#L71

```
$ filterdiff my.patch
diff --git a/haskell-language-server.cabal b/haskell-language-server.cabal
index 377dcf12f1..d273fb3630 100644
--- a/haskell-language-server.cabal
+++ b/haskell-language-server.cabal
@@ -1505,7 +1505,7 @@ library hls-ormolu-plugin
     , lsp
     , mtl
     , process-extras  >= 0.7.1
-    , ormolu          ^>=0.5.3 || ^>= 0.6 || ^>= 0.7 || ^>=0.8
+    , ormolu          ^>=0.5.3 || ^>= 0.6 || ^>= 0.7 || ^>=0.8 || ^>=0.9
     , text
     , transformers
```
