From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: minor fixup
Date: Mon, 22 Sep 2025 05:58:57 +0000
Message-ID: <437262.rc2366801555@nixpkgs.nixlore.dev>
In-Reply-To: <437262.patch.c2ecb970df59@nixpkgs.nixlore.dev>
References: <437262@nixpkgs.nixlore.dev> <437262.patch.c2ecb970df59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437262#discussion_r2366801555
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -49,7 +49,7 @@ in
>  
>        memoryPercent = lib.mkOption {
>          default = 50;
> -        type = lib.types.int;
> +        type = lib.types.ints.between 0 100;

> > > The non-negative ZRAM size is covered by #444426.
> >
> > With commit af3321b3c2c3 ("nixos/zram: prevent implicitly disabling negative-sized ZRAM") from #444426 merged, this PR should be considered superseded and should be closed.
>
> What about the update to `description`?

The `description` update is a good improvement. Sorry for forgetting about this.

PR LGTM after reverting the `type` change that conflicts with commit af3321b3c2c3 ("nixos/zram: prevent implicitly disabling negative-sized ZRAM"):

```suggestion
        type = lib.types.int;
```
