From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 27 Aug 2026 10:58:23 +0000
Message-ID: <524420.rc3871071161@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3871071161
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,347 @@
> [...]
> +    assertions = [
> +      {
> +        assertion =
> +          !(cfg.enableTraefik && (cfg.domain == null || match "^.*(:[[:digit:]]+)$" cfg.domain != null));
> +        message = "`services.pelican-panel.domain` cannot be null or contain a port while `services.pelican-panel.enableTraefik` is enabled";
> +      }
> +      {
> +        assertion = (cfg.domain == null || match cfg.domain "https?://.*" != null);

```suggestion
        assertion = (cfg.domain == null || match "https?://.*" cfg.domain != null);
```

The syntax for [`lib.match`](https://noogle.dev/f/lib/match/) is the other way around
