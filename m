From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: add l0b0 as maintainer
Date: Sun, 15 Nov 2026 22:27:36 +0000
Message-ID: <588628.rc4580519136@nixpkgs.nixlore.dev>
In-Reply-To: <588628.patch.b5ac5ad1d227@nixpkgs.nixlore.dev>
References: <588628@nixpkgs.nixlore.dev> <588628.patch.b5ac5ad1d227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588628#discussion_r4580519136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
> @@ -101,4 +101,6 @@ in
>      )
>      ${serverName}.succeed(f"exit $(systemctl show --property=ExecMainStatus --value {service_name})")
>    '';
> +
> +  meta.maintainers = [ lib.maintainers.l0b0 ];

```suggestion
  meta = {
    inherit (pkgs.ssh-audit.meta) maintainers;
  };
```
