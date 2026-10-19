From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: remove dependency on appimage-run fhs
Date: Mon, 19 Oct 2026 10:31:00 +0000
Message-ID: <457069.c6265160111@nixpkgs.nixlore.dev>
In-Reply-To: <457069@nixpkgs.nixlore.dev>
References: <457069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457069#issuecomment-6265160111
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3469014478
> I see that many of its dependencies are for `i686-linux`. In particular, `onetbb` is also built for `i686-linux`. Tracing it, I believe `app-image.run` is the culprit:
> ```
> $ nix why-depends --derivation /nix/store/p0rn9q87nbvznl51ccq074wkjg1r19rf-davinci-resolve-20.2.2.drv /nix/store/cyw2n76nibvnd9wr7k85ryg8qrr7yd1j-onetbb-2022.2.0.drv
> /nix/store/p0rn9q87nbvznl51ccq074wkjg1r19rf-davinci-resolve-20.2.2.drv
> └───/nix/store/chf7vyjh7qv2h935crhw5rykjsyz418p-davinci-resolve-20.2.2.drv
>     └───/nix/store/j854sa3gksvwsnhimh0cdyp4w3jbnlxx-appimage-run.drv
>         └───/nix/store/1fdbq84p0hknab8n12lp7l3wrbr0ihx7-appimage-run-init.drv
>             └───/nix/store/p57ygpbhlc7rmwxfjy98mdm02jbfmvmp-appimage-run-fhs.drv
>                 └───/nix/store/ib67f0q2cvx26iivdzlkx0g4ax0l0haa-appimage-run-usr-multi.drv
>                     └───/nix/store/cyw2n76nibvnd9wr7k85ryg8qrr7yd1j-onetbb-2022.2.0.drv
> ```
