From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 13 Apr 2026 19:58:37 +0000
Message-ID: <509697.rc3075475641@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3075475641
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/devShell.nix b/pkgs/stdenv/devShell.nix
> @@ -0,0 +1,30 @@
> [...]
> +assert drv?drvPath && drv.type or null == "derivation";
> +
> +# TODO: fork and improve nix-shell logic
> +(pkgs.buildPackages.writeScriptBin "devShell" ''
> +  #!${pkgs.buildPackages.runtimeShell}
> +
> +  # TODO replicate in bash
> +  exec ${pkgs.buildPackages.nix}/bin/nix-shell ${builtins.unsafeDiscardOutputDependency drv.drvPath}

Ignore this, I'm going to replace this with [get-env.sh](https://github.com/NixOS/nix/blob/master/src/nix/get-env.sh) from Nix.
