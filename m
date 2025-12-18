From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Thu, 18 Dec 2025 23:23:59 +0000
Message-ID: <468244.rc2632984909@nixpkgs.nixlore.dev>
In-Reply-To: <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2632984909
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -64,21 +68,27 @@ buildGoModule rec {
> [...]
>    postInstall = ''
> -    # fix up go-specific executable naming derived from package name, upstream
> +    # Fix up go-specific executable naming derived from package name, upstream
>      # also calls it `forgejo-runner`
>      mv $out/bin/runner $out/bin/forgejo-runner
> +
> +    # provide backward compatbility since v12 removed bundled git
> +    wrapProgram $out/bin/forgejo-runner --prefix PATH : ${lib.makeBinPath [ git ]}

Not strictly an issue, but I would like to point out, that `--prefix` shadows whatever other `git` may already be in the `$PATH`.

For example, `nixos/gitea-actions-runner` adds `gitMinimal` to the systemd unit `$PATH` by default when using `:host`, but our wrapped `git` will take precedence over that `gitMinimal`.

I feel like `--suffix` might be better here, especially in the spirit of backwards compatibility. E.g. this breaks users that use `:host` with `gitFull` and rely on `git` being `gitFull`.

But I can also see how this discussion could go both ways, where we explicitly don't want to rely on whatever `git` is already in the `PATH`.

```suggestion
    wrapProgram $out/bin/forgejo-runner --suffix PATH : ${lib.makeBinPath [ git ]}
```

Not blocking.
