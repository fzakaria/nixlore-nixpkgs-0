From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sat, 06 Jun 2026 11:17:14 +0000
Message-ID: <527621.rc3367192418@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3358611011@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3358611011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3367192418
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,474 @@
> [...]
> +    ];
> +
> +    systemd.services.matrix-authentication-service = rec {
> +      after = optional cfg.createDatabase "postgresql.service" ++ cfg.serviceDependencies;
> +      wants = after;
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "matrix-authentication-service";

That sounds good theoretically.
However, mas try to access: `"${cfg.package}/share/matrix-authentication-service"`
And because of dynamic users, it fails to do so.
In short, I'm getting errors like : 
```
juin 06 13:21:53 jonquille mas-cli[845544]: 2026-06-06T11:21:53.102363Z  INFO mas_templates:242 Loading templates from filesystem root=/nix/store/9kcq33rpsf1nk916qvns3ynflcdqqd0a-matrix-authentication-service-1.17.0/share/matrix-authentication-service/templates
juin 06 13:21:53 jonquille mas-cli[845544]: Error: Permission denied (os error 13)
```
