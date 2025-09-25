From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Thu, 25 Sep 2025 06:24:52 +0000
Message-ID: <445757.rc2377884894@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r2377884894
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -101,6 +160,37 @@ in
> [...]
> +      };
> +
> +      startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
> +      after = [ "docker.service" ];
> +      requires = [ "docker.service" ];
> +    };
> +
> +    systemd.user.timers.docker-prune = mkIf cfg.autoPrune.enable {

```suggestion
    systemd.user.timers.docker-prune = lib.mkIf cfg.autoPrune.enable {
```
