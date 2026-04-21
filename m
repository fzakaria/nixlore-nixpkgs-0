From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 14:45:42 +0000
Message-ID: <509610.rc3118273577@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118273577
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,83 @@
> [...]
> +        pkgs.autokuma
> +      ];
> +
> +      services.uptime-kuma.enable = true;
> +
> +      services.autokuma = {
> +        enable = true;
> +        kumaUrl = "http://localhost:3001";

Guard against someone changing the default port (requires `config` to be passed alongside `pkgs, lib, ...`)

```suggestion
        kumaUrl = "http://${config.services.uptime-kuma.settings.HOST}:${config.services.uptime-kuma.settings.PORT}";
```

or maybe

```suggestion
        kumaUrl = with config.services.uptime-kuma.settings; "http://${HOST}:${PORT}";
```

Applies to many other sections of the test as well.

Another alternative would be to set `host` and `port` in a top-level `let` binding and then pass them also to `services.uptime-kuma.settings`. That way you wouldn't have to refer to `config.services.uptime-kuma.settings` all the time.
