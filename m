From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Mon, 30 Mar 2026 17:59:59 +0000
Message-ID: <496820.rc3011361769@nixpkgs.nixlore.dev>
In-Reply-To: <496820.patch.b3b2449b855e@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev> <496820.patch.b3b2449b855e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#discussion_r3011361769
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -17,6 +17,16 @@ in
> [...]
> +        default = null;
> +        description = "Dynamic user account under which the openbao service runs.";
> +      };
> +      group = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = "Group under which the openbao service runs.";
> +      };

We don't need to make this configurable. Having them hardcoded as `openbao` below is more than enough.

```suggestion
```
