From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Mon, 07 Sep 2026 10:09:56 +0000
Message-ID: <552347.rc3948676564@nixpkgs.nixlore.dev>
In-Reply-To: <552347.rc3898037284@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.rc3898037284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3948676564
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -8,6 +8,10 @@
>    openssl,
>    nodejs,
>    nix-update-script,
> +  withSync ? true,
> +  withServer ? true,
> +  withImport ? true,
> +  withLSP ? true,

@SuperSandro2000 These flags are just the [default flags from the upstream project](https://github.com/cooklang/cookcli/blob/9b19857fa3518a49e53bb3eb0423d4dd80aec065/Cargo.toml#L17) except for the `self-update` flag which in nixpkgs doesn't serve any purpose. If it were not for the `self-update` flag we would just be using the default flags as those features are quite essential to the application in most cases.

But because we have to specify those flags manually anyway we were thinking it makes sense to have them as arguments in order to let people potentially disable them if they want to build a smaller `cook-cli` for things like CI pipelines.
