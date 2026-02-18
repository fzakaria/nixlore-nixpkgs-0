From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 13:55:56 +0000
Message-ID: <491672.rc2822485873@nixpkgs.nixlore.dev>
In-Reply-To: <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2822485873
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject/package.nix b/pkgs/by-name/op/openproject/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  rustPackages = rust.packages.stable;
> +  rustPlatform = rustPackages.rustPlatform;
> +
> +  rubyEnv = bundlerEnv {
> +    name = "openproject-env-${version}";
> +
> +    ruby = opf-ruby;
> +    gemdir = src;

... however, the evaluation error comes from here: Hydra forbids IFD and so it pukes when `bundlerEnv` tries to import `gemset.nix` from the patched source.

I imagine bundlerEnv should have some option to get passed a `gemset.nix` directly ... hopefully.
