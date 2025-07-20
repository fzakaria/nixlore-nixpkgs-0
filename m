From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 20 Jul 2025 09:12:54 +0000
Message-ID: <426687.rc2217713131@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2217713131
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,176 @@
> [...]
> +    users.users.${cfg.user} = {
> +      name = cfg.user;
> +      description = lib.mkDefault "Memos service user";
> +      isSystemUser = true;
> +      group = cfg.group;
> +    };
> +
> +    users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };

```suggestion
    users.groups.${cfg.group} = { };
```
this is usually enough
