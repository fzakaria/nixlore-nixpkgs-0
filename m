From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Thu, 30 Oct 2025 18:17:52 +0000
Message-ID: <455994.c3469411551@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3469411551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone help me updating https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/prefer-remote-fetch/default.nix#L25 to fit this?

I removed the overlay from my config and then was greeted with which probably means some other change is required:

```
nix-repl> fetchurl.overrideDerivation (_: { abc = ""; })
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/sandro/src/nixpkgs/lib/customisation.nix:180:29:
          179|         # Change the result of the function call by applying g to it
          180|         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
             |                             ^
          181|       in

       … while evaluating a branch condition
         at /home/sandro/src/nixpkgs/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'drvAttrs' missing
       at /home/sandro/src/nixpkgs/lib/customisation.nix:103:28:
          102|     let
          103|       newDrv = derivation (drv.drvAttrs // (f drv));
             |                            ^
          104|     in
```
