From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Sun, 09 Nov 2025 06:51:48 +0000
Message-ID: <450469.rc2507638293@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2507638293
X-GitHub-Login: ShamrockLee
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

I wonder how this would pass.

Could @examosa or some GNU Make expert teach me how Make would treat `make PREFIX=\$(out)`? I'm surprised that it passes the build.

If this pattern works, how about the following?

```suggestion
  makeFlags = [ "PREFIX=$(prefix)" ];
```

Since `prefix` is known by `pkgs/stdenv/generic/setup.sh`:

https://github.com/NixOS/nixpkgs/blob/899c40e6f8ed0baee363a7a5d3be39241a40a1b7/pkgs/stdenv/generic/setup.sh#L960-L965
