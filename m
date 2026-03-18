From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Wed, 18 Mar 2026 19:19:24 +0000
Message-ID: <492160.rc2955703159@nixpkgs.nixlore.dev>
In-Reply-To: <492160.patch.8ccb319a2e49@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev> <492160.patch.8ccb319a2e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#discussion_r2955703159
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -80,7 +77,7 @@ jobs:
>  
>        - name: Build shell
>          if: contains(matrix.builds, 'shell')
> -        run: echo "${{ matrix.systems }}" | xargs -n1 nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system
> +        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system '${{ matrix.system }}'

This is already better than before, but I'd rather avoid the `${{}}` interpolation into a shell script.

Even though `matrix.system` is a known quantity that doesn't contain bash syntax, this feels like a good oppertunity to update this to fit with our standard practice of injecting via `env`.


```suggestion
        env:
          system: ${{ matrix.system }}
        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system "$system"
```
