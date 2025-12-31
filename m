From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Wed, 31 Dec 2025 13:39:09 +0000
Message-ID: <475372.rc2655418061@nixpkgs.nixlore.dev>
In-Reply-To: <475372.rc2655188053@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev> <475372.rc2655188053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#discussion_r2655418061
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/service.nix b/pkgs/by-name/re/redlib/service.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = {
> +    process.argv = [
> +      ""
> +      "${lib.getExe cfg.package} ${args}"

I think this needs to be:

```
# reset the ExecStart 
systemd.service.serviceConfig.ExecStart = lib.mkBefore [""];
# set argv
process.argv = [ (lib.getExe cfg.package) args ];
```

instead

This is because the default value of `ExecStart` is

```
    ExecStart = [
          (escapeSystemdExecArgs config.process.argv)
        ];
```

which would simply expand to

```
   ExecStart = "  ''  '/nix/store/xxx-redlib/bin/redlib --arg1 --arg2'";
```

which is wrong and not equivalent to the original file
