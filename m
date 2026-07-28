From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 19:21:20 +0000
Message-ID: <540530.rc3668538891@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668538891
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +      systemd.tmpfiles.settings."10-noctalia-greeter" = {
> +        "/var/lib/noctalia-greeter".d = {
> +          inherit user group;
> +          mode = "0750";
> +        };
> +
> +        "/var/lib/noctalia-greeter/greeter.toml".C = {
> +          argument = "${format.generate "greeter.toml" cfg.settings}";

nit: the interpolation here is redundant, can just be
```
argument = format.generate "greeter.toml" cfg.settings;
```
