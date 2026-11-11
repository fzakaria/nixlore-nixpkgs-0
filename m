From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Wed, 11 Nov 2026 23:02:23 +0000
Message-ID: <574536.rc4544171212@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4544171212
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -47,6 +28,17 @@ in
> [...]
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.command-not-found.override { inherit (cfg) dbPath; };
> +      defaultText = lib.literalExpression ''
> +        pkgs.command-not-found.override { inherit (cfg) dbPath; }
> +      '';
> +      description = ''
> +        You can use a completely different `command-not-found` script here if you wish.


```suggestion
        The command-not-found package to use.
```

Probably best to stay consistent with other `package` options here.
