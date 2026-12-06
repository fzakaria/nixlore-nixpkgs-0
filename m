From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/manyfold: init; manyfold: init at 0.153.4
Date: Sun, 06 Dec 2026 12:46:33 +0000
Message-ID: <587670.rc4816811603@nixpkgs.nixlore.dev>
In-Reply-To: <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev> <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670#discussion_r4816811603
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf lib.types.str;
> +        options = { };
> +      };
> +      default = { };

The absence of any [required options](https://manyfold.app/sysadmin/configuration.html#required) should trigger an assertion. 

there's some low hanging fruit here: 
```suggestion
      default = {
        PUID = cfg.user.pid;
        GUID = cfg.group.gid;
      };
```

`SECRET_KEY_BASE_FILE ` would be nice to expose.
