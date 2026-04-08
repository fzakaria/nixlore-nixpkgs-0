From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:29:41 +0000
Message-ID: <501943.rc3053704499@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053704499
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -88,25 +144,26 @@ in
> [...]
> -        ```
> +        one service and one nodes by inserting them into the database manually, e.g.
> +        by running the equivalent SQL for your database backend.
>  
>          {option}`${opt.singleNode.enable}` does this automatically when enabled
>        '';
>  
>        package = lib.mkPackageOption pkgs "syncstorage-rs" { };

```suggestion
      package = lib.mkOption {
        type = lib.types.nullOr lib.types.package;
        description = ''
          Syncstorage server package.
        '';
        default = null;
        defaultText = lib.literalExpression ''
          if services.firefox-syncserver.database.type == "mysql" then
            pkgs.syncstorage-rs-mysql
          else
            pkgs.syncstorage-rs-pgsql
        '';
      };
```
