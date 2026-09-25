From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Fri, 25 Sep 2026 00:25:21 +0000
Message-ID: <566538.rc4099824603@nixpkgs.nixlore.dev>
In-Reply-To: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev> <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538#discussion_r4099824603
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
> @@ -0,0 +1,40 @@
> [...]
> +      isSystemUser = true;
> +      group = "openlinkhub";
> +    };
> +
> +    services.udev.packages = [ cfg.package ];
> +
> +    systemd.services.openlinkhub = {
> +      description = "OpenLinkHub device controller and WebUI";

nitpick (not blocking): the dashboard is optional

```suggestion
      description = "OpenLinkHub device controller and REST server";
```

see also: https://github.com/nix-community/home-manager/pull/9631#discussion_r4089394749
