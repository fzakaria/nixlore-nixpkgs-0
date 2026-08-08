From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sat, 08 Aug 2026 18:04:41 +0000
Message-ID: <548530.rc3741268175@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3741268175
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dispatcharr.nix b/nixos/modules/services/web-apps/dispatcharr.nix
> @@ -0,0 +1,276 @@
> [...]
> +      example = "/run/secrets/dispatcharr-secret-key";
> +      description = ''
> +        Path to a file containing the Django secret key.
> +
> +        This file is loaded as a systemd EnvironmentFile and should contain a
> +        single line of the form `DJANGO_SECRET_KEY=your-secret-key`.
> +      '';
> +    };

Could we get something with [systemd credentials](https://systemd.io/CREDENTIALS/) instead? It's usually better when we have a free-form attrset instead, so each secret can be stored separately.

e.g.,

```nix
services.dispatcharr.environmentSecrets = {
  DJANGO_SECRET_KEY = "/run/secrets/dispatcharr-secret-key";
};
```
