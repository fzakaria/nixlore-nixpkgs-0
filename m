From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Mon, 05 Oct 2026 17:28:09 +0000
Message-ID: <445757.rc4186843886@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r4186843886
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -101,6 +161,37 @@ in
> [...]
> +      };
> +
> +      startAt = lib.optional cfg.autoPrune.enable cfg.autoPrune.dates;
> +      after = [ "docker.service" ];
> +      requires = [ "docker.service" ];
> +    };
> +
> +    systemd.user.timers.docker-prune = lib.mkIf cfg.autoPrune.enable {

```suggestion
    systemd.user.timers.docker-prune = lib.mkIf cfg.autoPrune.enable {
    unitConfig.ConditionUser = "!root";
```
same as above
