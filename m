From: "devloberto" <devloberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: fix adminer devenv service when using adminneo pkg
Date: Thu, 05 Feb 2026 11:02:28 +0000
Message-ID: <486883.c3852839962@nixpkgs.nixlore.dev>
In-Reply-To: <486883@nixpkgs.nixlore.dev>
References: <486883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486883#issuecomment-3852839962
X-GitHub-Login: devloberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative (reduces one layer of symlinks, but rebuilds package):
> 
> ```nix
> package = pkgs.adminneo.overrideAttrs(previous: { 
>    postInstall = (previous.postInstall or "") + ''
>       ln -s adminneo.php $out/adminer.php
>     ''; 
> });
> ```
> 
> This in effect patches the line you want to add directly into the installation script.

Nice, this works perfectly. thx! 🙂 
So I'm fine with closing the PR if you want.

---

Not important, just fyi: I don't have a clue why devenv couldn't build your first suggestion:

```
package = pkgs.symlinkJoin {
   name = "adminneo-wrapper";
   paths = [ pkgs.adminneo ];
   postBuild = "ln -s adminneo.php $out/adminer.php";
}
```

resulted in

```
direnv: loading ~/src/homepage/.envrc
direnv: loading https://raw.githubusercontent.com/cachix/devenv/82c0147677e510b247d8b9165c54f73d32dfd899/direnvrc (sha256-7u4iDd1nZpxL4tCzmPG0dQgC5V+/44Ba+tHkPob1v2k=)
direnv: using devenv
direnv: .envrc changed, reloading
• Using Cachix caches: devenv
⠼ Building shell                                                                                                                                                                                                                                              direnv: ([/nix/store/wpj4la1jgf0p8aimfzx49gfr3228vk8f-direnv-2.37.1/bin/direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
error:
       error: Cannot build '/nix/store/cyh1x6gky9zhbllphq4gpd4vk13m5kqp-adminneo-wrapper.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k3ydhqbi7mvx5yiffgnmbf8xjqdc6iyl-adminneo-wrapper
error:
       error: Cannot build '/nix/store/l4il8qnmg9n3ss41c65fz1cvjdnqg1yj-devenv-processes-adminer.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s64x47sglq2bzrb31jhvs4j4hwidqqvn-devenv-processes-adminer
error:
       error: Cannot build '/nix/store/gglp64inbw43dn5aym2pvwv5jwrpqmny-tasks.json.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fzhj3gnmyafj63sapgrm5cvrc5v7jsnl-tasks.json
error:
       error: Cannot build '/nix/store/yfrqyadg7pp046aakg7if96wy9gw8nsi-process-compose.yaml.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/35si07fy3zqv4jpzpl158axysza5wsyb-process-compose.yaml
error:
       error: Cannot build '/nix/store/c7b53pkv8lbpl0021awfc5szbb0byjyv-devenv-shell-env.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/4h7a377zxf1hv48ka5wav6h8pjqjy1m9-devenv-shell-env
✖ Building shell in 5.00s
Error:   × Command `/nix/store/y7xz94fbmg4r4i4x0hf4i6fx95cz5cxh-devenv-nix-2.30.4/bin/nix --show-trace --extra-experimental-features nix-command --extra-experimental-features flakes --option lazy-trees true --option warn-dirty false --keep-going --max-jobs 3
  │ --option eval-cache false --option always-allow-substitutes true --option http-connections 100 --option extra-substituters https://devenv.cachix.org --option extra-trusted-public-keys devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=
  │ print-dev-env --profile /home/flo/src/homepage/.devenv/gc/shell -vv --log-format internal-json` failed with exit code 100

direnv: failed to build the devenv environment. devenv.nix may contain errors. see above.
```
