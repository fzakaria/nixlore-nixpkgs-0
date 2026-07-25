From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sat, 25 Jul 2026 12:34:49 +0000
Message-ID: <535595.rc3650169693@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3650169693
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +      script =
> +        let
> +          user = config.services.gitlab.user;
> +          group = config.services.gitlab.group;
> +        in
> +        ''
> +          mkdir -p $(dirname ${cfg.keyFile})
> +          mkdir -p $(dirname ${cfg.certFile})

These can be done in a single command:


```suggestion
          mkdir -p "$(dirname "${cfg.keyFile}")" "$(dirname "${cfg.certFile}")"
```
