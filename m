From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudquery: init at 6.36.1
Date: Mon, 13 Jul 2026 20:32:43 +0000
Message-ID: <531153.rc3573947184@nixpkgs.nixlore.dev>
In-Reply-To: <531153.patch.2985ed912bba@nixpkgs.nixlore.dev>
References: <531153@nixpkgs.nixlore.dev> <531153.patch.2985ed912bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531153#discussion_r3573947184
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  subPackages = [
> +    "."
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/cloudquery/cloudquery/cli/v6/cmd.Version=${finalAttrs.version}"

One less hardcoded value:

```suggestion
    "-X github.com/cloudquery/cloudquery/cli/v${lib.versions.major finalAttrs.version}/cmd.Version=${finalAttrs.version}"
```

Major bump rarely seems to happen for this package and `versionCheckHook` would alert us anyway, so this doesn't have that great of a benefit.
