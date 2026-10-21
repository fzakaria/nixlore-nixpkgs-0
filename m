From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: add `updateScript`
Date: Wed, 21 Oct 2026 12:08:59 +0000
Message-ID: <574594.c6315539012@nixpkgs.nixlore.dev>
In-Reply-To: <574594@nixpkgs.nixlore.dev>
References: <574594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574594#issuecomment-6315539012
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A comment on the original one would've been nicer since this PR started targeting the same unstable version as the original one.

Hello again @Hythera , when I opend this PR your PR was in draft and had no activtiy for 2 weeks. Since your account activty is private and nor did I see an open issue in SQLPage to update, I was unable to infer how active you are on GitHub. I even waited 24h between https://github.com/sqlpage/SQLPage/issues/1551 closing and cleaning this up to be an upgrade to 0.47.0. 

Again my only intent was to bais for action as I use SQLPage to track my [ML box's hardware](https://prayag.bhakar.org/blog/post/apollo-ai-compute-cluster-for-the-gpu-poor) stats and my teammate signed us up for another Kaggle competition and I need some of the SQLPage fixes pulled into my config so that I can safley monitor the server. Much better to fix it for everyone than just monkey patch (IMO)

> If your goal is to have automatic updates with for example r-ryantm adding the nix-update-script is unnecessary.

From my understanding the update script does not work on master, 

```
$ nix-shell maintainers/scripts/update.nix --argstr package sqlpage
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/reap/Desktop/nixpkgs/maintainers/scripts/update.nix:308:3:
          307|   '';
          308|   shellHook = ''
             |   ^
          309|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package with an attribute name `sqlpage` does not have a `passthru.updateScript` attribute defined.
```

nor did it work on your draft PR (still doesn't work on your published PR)

```bash
$ nix-shell maintainers/scripts/update.nix --argstr package sqlpage
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/reap/Desktop/nixpkgs/maintainers/scripts/update.nix:308:3:
          307|   '';
          308|   shellHook = ''
             |   ^
          309|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package with an attribute name `sqlpage` does not have a `passthru.updateScript` attribute defined.

$ git status
On branch update/sqlpage
```

In order to onboard to the update script a pacakge needs `pkg.updateScript` even if it's just `{ }`. 

https://github.com/NixOS/nixpkgs/blob/0f706fb70bf69ed1ba5f4148d36a250303ee45c7/maintainers/scripts/update.nix#L13

https://github.com/NixOS/nixpkgs/blob/0f706fb70bf69ed1ba5f4148d36a250303ee45c7/maintainers/scripts/update.nix#L114-L116

this is why so many packages in nixpkgs have the idiom.

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+passthru.updateScript+%3D+nix-update-script+%7B+%7D%3B&type=code
