From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:45:06 +0000
Message-ID: <574536.rc4299652146@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299652146
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -47,6 +33,13 @@ in
> [...]
>      };
>  
> +    package = lib.mkPackageOption pkgs "command-not-found" {
> +      extraDescription = ''
> +        The package used by `command-not-found' module.
> +        For example, you can use a `command-not-found` that has a different `dbPath` if you wish.
> +      '';
> +    };

Now the `dbPath` option doesn't do much anymore. Maybe the default package should be something like `command-not-found.override { inherit (cfg) dbPath; }` if that works. (You probably won't be able to use `mkPackageOption` anymore in that case.)

Also, about the description: If the user wishes to use a different `dbPath`, setting the `dbPath` option is probably still the preferred method.
