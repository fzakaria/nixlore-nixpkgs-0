From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Mon, 28 Sep 2026 20:40:00 +0000
Message-ID: <567404.rc4126811996@nixpkgs.nixlore.dev>
In-Reply-To: <567404.patch.f69517f2e45a@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev> <567404.patch.f69517f2e45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#discussion_r4126811996
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  git,
> +  stdenv,
> +  curl,
> +  curlMinimal,
> +}:

[commenting here for threading's sake, but this applies to all of the overrides here.]

this breaks some overriding that you may want to do. for example, on current master, i can do `nix-build -E '(import ./. {}).gitMinimal.override { withSsh = true; }'` and get a working git. however, on this pr, that override gives
```console
$ nix-build -E '(import ./. {}).gitMinimal.override { withSsh = true; }'
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:1:
            1| (import ./. {}).pkgs.gitMinimal.override { withSsh = true; }
             | ^

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/whispers/code/nixpkgs/primary/lib/customisation.nix:172:22:
          171|             */
          172|             newArgs: makeOverridable f (origArgs // (if isFunction newArgs then newArgs origArgs else newArgs))
             |                      ^
          173|           );

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'withSsh'
       at /home/whispers/code/nixpkgs/primary/pkgs/by-name/gi/gitMinimal/package.nix:1:1:
            1| {
             | ^
            2|   git,
```
something like this still works to get the same effect but is much more inconvenient and makes this wrapper less transparent: `nix-build -E 'let pkgs = import ./. {}; in pkgs.gitMinimal.override { git = pkgs.git.override { withSsh = true; }; }'`.

this is an artifact of the second layer of `callPackage` introduced by this, where there was only one prior.

this can still be worked around in by-name, but it has to look a little different. our understanding is that the current idiomatic pattern looks something like this: https://github.com/NixOS/nixpkgs/blob/f9fcddf314da8ce41fc91e2751ae8c9fec10b483/pkgs/by-name/gr/grub2_efi/package.nix.
