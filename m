From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:27:02 +0000
Message-ID: <426687.rc2312032272@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312032272
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    services.memos.settings = lib.mkDefault {
> +      MEMOS_MODE = "prod";
> +      MEMOS_ADDR = "127.0.0.1";
> +      MEMOS_PORT = "5230";
> +      MEMOS_DATA = cfg.dataDir;
> +      MEMOS_DRIVER = "sqlite";
> +      MEMOS_INSTANCE_URL = "http://localhost:5230";
> +    };

Q1: Is there a reason here to use `mkDefault` over `mkOptionDefault`?

Q2: why set these here in `config` instead of directly in the `settings` option?

Q3: would these make sense as explicitly declared sub-options within a freeform `settings` submodule?
    One disadvantage of a submodule with explicit options: it becomes difficult to _not_ define the vales that have explicitly declared options, since all declared options are always present in the final value.

E.g. Freeform submodule option
```nix
settings = lib.mkOption {
  type = lib.types.submodule {
    freeformType = envFileFormat.type;
    options = {
      MEMOS_MODE = lib.mkOption {
        type = lib.types.str;
        default = "prod";
        description = "TODO";
      }
      MEMOS_DATA = lib.mkOption {
        type = lib.types.path;
        default = cfg.dataDir;
        defaultText = lib.literalExpression "config.${opt.dataDir}";
        description = "TODO";
      };
      # etc...
    };
  };
  description = ''
    The environment variables to configure Memos.
    ::: {.note}
    At time of writing, there is no clear documentation about possible values.
    It's possible to convert CLI flags into these variables.
    Example : CLI flag "unix-sock" converts to {env}`MEMOS_UNIX_SOCK`.
    :::
  '';
  example = {
    MEMOS_MODE = "prod";
    MEMOS_ADDR = "127.0.0.1";
    MEMOS_PORT = "5230";
    MEMOS_DATA = "/var/lib/memos/";
    MEMOS_DRIVER = "sqlite";
    MEMOS_INSTANCE_URL = "http://localhost:5230";
  };
  default = { };
};
```
Note: it seems strange that this default definition is almost identical to the option's `example`.

---

I suspect what we want here is to replace the `example` with a documented `default` declared in the option?
```nix
settings = lib.mkOption {
  type = envFileFormat.type;
  description = ''
    The environment variables to configure Memos.
    ::: {.note}
    At time of writing, there is no clear documentation about possible values.
    It's possible to convert CLI flags into these variables.
    Example : CLI flag "unix-sock" converts to {env}`MEMOS_UNIX_SOCK`.
    :::
  '';
  default = {
    MEMOS_MODE = "prod";
    MEMOS_ADDR = "127.0.0.1";
    MEMOS_PORT = "5230";
    MEMOS_DATA = cfg.dataDir;
    MEMOS_DRIVER = "sqlite";
    MEMOS_INSTANCE_URL = "http://localhost:5230";
  };
  defaultText = lib.literalExpression ''
    {
      MEMOS_MODE = "prod";
      MEMOS_ADDR = "127.0.0.1";
	    MEMOS_PORT = "5230";
	    MEMOS_DATA = config.${opt.dataDir};
	    MEMOS_DRIVER = "sqlite";
	    MEMOS_INSTANCE_URL = "http://localhost:5230";
	  }
  '';
};
```
Note: because we have a dynamic value here, we also need a `defaultText` to define the "literal" representation

Note: the above assumes you add `opt = options.services.memos` to the top of the file, next to `cfg`'s binding.
