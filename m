From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Wed, 19 Aug 2026 06:32:53 +0000
Message-ID: <550208.c5338426665@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5338426665
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They don't need to be listed in `lib.licenses` to be included in `config.allowlistedLicenses` settings `config.allowlistedLicenses` to this would have the same result as your current `allowUnfreePredicate`.
> 
> ```nix
> config.allowlistedLicenses = [ 
>   lib.licenses.nvidiaCuda
>   lib.licenses.nvidiaCudaRedist
> ]
> ++ lib.attrValues _cuda.lib.licenses;
> ```

Except yes they did, otherwise you run into infinite recursion because the package set cannot depend on its values in such a fashion:

```console
$ git checkout f6a38f9a4e93843f83942b735f316ff85d495600
$ nix eval -f . --arg config '{pkgs, ...}: { allowlistedLicenses = [pkgs.lib.licenses.nvidiaCuda pkgs.lib.licenses.nvidiaCudaRedist] ++ pkgs.lib.attrValues pkgs._cuda.lib.licenses; }' cudaPackages.cudnn
error:
       … while evaluating a branch condition
         at /home/connorbaker/nixpkgs/pkgs/stdenv/booter.nix:107:9:
          106|       thisStage =
          107|         if args.__raw or false then
             |         ^
          108|           args'

       … in the right operand of the update (//) operator
         at /home/connorbaker/nixpkgs/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating definitions from `nixpkgs.config':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at «string»:1:107:
            1| {pkgs, ...}: { allowlistedLicenses = [pkgs.lib.licenses.nvidiaCuda pkgs.lib.licenses.nvidiaCudaRedist] ++ pkgs.lib.attrValues pkgs._cuda.lib.licenses; }
             |
```

It works now, but that is the result of other changes to config.nix:

```console
$ git checkout master
Updating files: 100% (45890/45890), done.
Previous HEAD position was f6a38f9a4e93 Revert "config: add and document {allow,block}listedLicenses"
Switched to branch 'master'
Your branch is up to date with 'origin/master'.
$ nix eval -f . --arg config '{pkgs, ...}: { allowlistedLicenses = [pkgs.lib.licenses.nvidiaCuda pkgs.lib.licenses.nvidiaCudaRedist] ++ pkgs.lib.attrValues pkgs._cuda.lib.licenses; }' cudaPackages.cudnn
«derivation /nix/store/xahxp5z24n3bhh0ab51aiz3h2slqa24v-cuda12.9-cudnn-9.22.0.52.drv»
```

Using `allowUnfreePredicate` allowed me to sidestep the problem for whatever reason (relating to the fixed point).

Also different are the semantics: join (allow list) vs. meet (our predicate). As well as the method of comparison.
