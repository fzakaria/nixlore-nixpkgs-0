From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 13:12:46 +0000
Message-ID: <591716.rc4658243001@nixpkgs.nixlore.dev>
In-Reply-To: <591716.patch.769b28bcae44@nixpkgs.nixlore.dev>
References: <591716@nixpkgs.nixlore.dev> <591716.patch.769b28bcae44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716#discussion_r4658243001
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chhoto-url.nix b/nixos/modules/services/web-apps/chhoto-url.nix
> @@ -141,6 +141,15 @@ in
> [...]
> +
> +          CHHOTO_HEALTH_PORT = lib.mkOption {
> +            type = lib.types.port;
> +            description = ''
> +              The port of the health check endpoint (`/healthz`), which always listens on 127.0.0.1.
> +              Set to `0` to disable it.
> +            '';
> +            default = 1729;

IMO this should default to `0` (i.e. disabled). It looks like this endpoint is mainly used for docker healthchecks (see https://github.com/SinTan1729/chhoto-url/blob/5e7154b2b49166a2198a6b5a016feac6955903b9/deploy/compose.yaml#L65), so we don't really need it. You can of course still enable it in the nixos test, if you want to test this endpoint.
