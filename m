From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-apps/stash: improve configuration generation
Date: Wed, 11 Nov 2026 13:55:39 +0000
Message-ID: <573579.c6797735667@nixpkgs.nixlore.dev>
In-Reply-To: <573579@nixpkgs.nixlore.dev>
References: <573579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573579#issuecomment-6797735667
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also been getting this when trying to update stash along with my system and I'm not sure what's wrong, can someone assist?
> 
> ```
> error: Cannot build '/nix/store/4l8c8rhdl5212xxaxzh3w3zk4wi1gczp-stash-0.31.1.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/zgg9fcygajkfac4190arlj5ia554a1wm-stash-0.31.1
>        Last 9 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/jmg42hry216k4lzpvvfqi66ldrg1n904-source
>        > source root is source
>        > Running phase: patchPhase
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: configurePhase
>        > 2026/11/10 19:41:21 failed to create modcache index dir: mkdir /homeless-shelter: permission denied
>        > exit status 1
>        > cmd/stash/main.go:1: running "go": exit status 1
>        For full logs, run:
>          nix log /nix/store/4l8c8rhdl5212xxaxzh3w3zk4wi1gczp-stash-0.31.1.drv
> error: Cannot build '/nix/store/73af7k2b1n42gldpxy53y0xcfwgw9m39-unit-stash.service.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/j3mljdysiijwnf0aq8w125nzjg60zah9-unit-stash.service
> error: Cannot build '/nix/store/76r9sc80qw6v4sasdk8xyd0aizlyjmgx-system-units.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/n9c7zbj6hqz0p9lx0d62pgkfhbaj1an8-system-units
> error: Cannot build '/nix/store/aiwdhx8zj3x4zmbgghbk0vn8riqs60b3-system-units.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/hcdkj6dkz6zxvm8yv8007kbcc8hdxl28-system-units
> error: Cannot build '/nix/store/n2vbidfwwvvjfav3bvkqa524ihcg0ai5-system-units.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/yw200qvac92dfqhvv9hlqcyg9p7m08nx-system-units
> error: Cannot build '/nix/store/944562v9lzsv7pp0hxwp07dikxyirjmc-etc.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/s3667qa4rnp5b5j3fn6mj5jfd5ykhyqy-etc
> error: Cannot build '/nix/store/a938if8hb8jajarcsviz71aav48qkd29-etc.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/7ip0vb1710agm8k3zdb4sqgzzkrgqrwg-etc
> error: Cannot build '/nix/store/x2k9hf96zcxq7fbg931lchqnfrnavh2j-etc.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/p0cip2lvj7f15kvaq68f6yclmfvc2qxr-etc
> ```
> 
> I think this is something that the stash package itself needs to fix, I tried to have a go at it but I couldn't fix this

This should be fixed with https://github.com/NixOS/nixpkgs/pull/586418
Its a pretty difficult to reproduce Issue, but sometimes i also have the issue now and it worked locally now
