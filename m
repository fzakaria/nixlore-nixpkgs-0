From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 01:13:55 +0000
Message-ID: <440513.rc2418286192@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418286192
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,114 @@
> [...]
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      description = "Extra command line arguments to pass to gunicorn.";
> +    };
> +
> +    process.unit = lib.mkOption {
> +      type = lib.types.str;
> +      default = "gunicorn-${config._module.args.name}";

Instead of reaching for `config._module.args`, you can just add `name` to the arg list up top, see comment with `settingsFile`.

```suggestion
      default = "gunicorn-${name}";
```
