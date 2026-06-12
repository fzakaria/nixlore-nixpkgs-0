From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Fri, 12 Jun 2026 15:28:21 +0000
Message-ID: <518860.rc3404443417@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3404443417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +49,31 @@ in
>            a shell script or `importas` from `pkgs.execline`.
>          '';
>        };
> +      environment = lib.mkOption {
> +        type = types.attrsOf (

```suggestion
        type = types.lazyAttrsOf (
```

Allow recursive definitions like
```nix
{
  PATH = "foo";
  BACKUP_PATH = config.process.environment.PATH;
}
```
