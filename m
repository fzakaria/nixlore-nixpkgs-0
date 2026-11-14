From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: allow ADMIN_PASSWORD_FILE in CREATE_ADMIN assertion
Date: Sat, 14 Nov 2026 01:04:39 +0000
Message-ID: <555375.rc4570428627@nixpkgs.nixlore.dev>
In-Reply-To: <555375.patch.c51f96dfbcc7@nixpkgs.nixlore.dev>
References: <555375@nixpkgs.nixlore.dev> <555375.patch.c51f96dfbcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555375#discussion_r4570428627
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -108,8 +108,11 @@ in
> [...]
>        {
> -        assertion = cfg.config.CREATE_ADMIN == 0 || cfg.adminCredentialsFile != null;
> -        message = "services.miniflux.adminCredentialsFile must be set if services.miniflux.config.CREATE_ADMIN is 1";
> +        assertion =
> +          cfg.config.CREATE_ADMIN == 0
> +          || cfg.adminCredentialsFile != null
> +          || cfg.config ? ADMIN_PASSWORD_FILE;
> +        message = "services.miniflux.adminCredentialsFile or services.miniflux.config.ADMIN_PASSWORD_FILE must be set if services.miniflux.config.CREATE_ADMIN is 1";

Require `ADMIN_USERNAME` or `ADMIN_USERNAME_FILE` alongside `ADMIN_PASSWORD_FILE` when `adminCredentialsFile` is unset:

```suggestion
        assertion =
          cfg.config.CREATE_ADMIN == 0
          || cfg.adminCredentialsFile != null
          || (
            (cfg.config ? ADMIN_USERNAME || cfg.config ? ADMIN_USERNAME_FILE)
            && cfg.config ? ADMIN_PASSWORD_FILE
          );
        message = "services.miniflux.adminCredentialsFile, or services.miniflux.config.ADMIN_PASSWORD_FILE together with ADMIN_USERNAME/ADMIN_USERNAME_FILE, must be set if services.miniflux.config.CREATE_ADMIN is 1";
```
