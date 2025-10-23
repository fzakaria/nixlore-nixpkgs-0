From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Thu, 23 Oct 2025 10:16:15 +0000
Message-ID: <452254.c3436154743@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3436154743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a lot of the following eval errors on the branch right now:

```
in job ‘pkgsCross.ghcjs.haskell.packages.ghc912.ghc.x86_64-linux’:
error:
       … while calling the 'deepSeq' builtin
         at /nix/store/6d9p4yficzywbpgg3pbr3m1xmqw2zbvf-source/lib/customisation.nix:490:35:
          489|     in
          490|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          491|

       … while evaluating the attribute 'outPath'
         at /nix/store/6d9p4yficzywbpgg3pbr3m1xmqw2zbvf-source/lib/customisation.nix:479:13:
          478|           value = commonAttrs // {
          479|             outPath = output.outPath;
             |             ^
          480|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: no C compiler provided for this platform
```

These are also present on `master`.
