From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Mon, 10 Nov 2025 18:11:41 +0000
Message-ID: <450469.rc2511514948@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2507638293@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2507638293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2511514948
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sjmulder";
> +    repo = "within";
> +    tag = finalAttrs.version;
> +    hash = "sha256-UyOgEe07K1LW5IbB7ngxelp+9Njq/NPPkWw3sxAQyVY=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

I borrowed this idiom from an example in the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlags).
Locally, setting `PREFIX=\$(out)` didn't seem to make any difference in the build; makefile syntax uses `$$` for a literal dollar sign ([reference](https://www.gnu.org/software/make/manual/html_node/Reference.html)).
`PREFIX=$(prefix)` doesn't work because the `prefix` defined in `pkgs/stdenv/generic/setup.sh` isn't `export`ed to the environment and so is not made available to make.
