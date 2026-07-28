From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Tue, 28 Jul 2026 14:26:49 +0000
Message-ID: <542082.c5105430473@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#issuecomment-5105430473
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this translate to a measurable difference in evaluation speed though? I've usually struggled to measure a significant difference since haskellPackages is so bottlenecked on the parser.

In my testing, not massively, but I'd prefer to land these kinds of cleanups for the memory wins. I can introduce a local function (`nullUnless`, `maybeAttr`, `ifArgument`, etc) for readability purposes. I tried setting the attributes like this, since we have `__ignoreNulls = true` in `stdenv.mkDerivation`:

```nix
    # all of these args default to null, and stdenv.mkDerivation ignores null attributes
    inherit
      sourceRoot
      setSourceRoot
      preCompileBuildDriver
      postCompileBuildDriver
      preUnpack
      postUnpack
      patches
      patchPhase
      preConfigure
      postConfigure
      preBuild
      postBuild
      preCheck
      postCheck
      preHaddock
      postHaddock
      preInstall
      postInstall
      preFixup
      postFixup
      ;
```

But it means we still have to allocate each attribute in the intermediary attrset, and is a memory regression.
