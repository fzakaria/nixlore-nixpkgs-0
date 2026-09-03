From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:51:28 +0000
Message-ID: <559239.rc3920035106@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3920035106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -117,6 +117,27 @@ in
> [...]
> +      nginx = {
> +        enable = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = ''
> +            Whether to configure a Nginx virtual host to serve selfoss.
> +
> +            Further nginx configuration can be done by adapting `services.nginx.virtualHosts.<name>`.

Would it make sense to be more explicit?

```suggestion
            Further nginx configuration can be done by adapting `services.nginx.virtualHosts.${config.services.selfoss.nginx.virtualHost}`.
```
