From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprdynamicmonitors: init at 1.4.0
Date: Wed, 14 Jan 2026 06:15:13 +0000
Message-ID: <479383.rc2689100642@nixpkgs.nixlore.dev>
In-Reply-To: <479383.patch.fffb803b6aa7@nixpkgs.nixlore.dev>
References: <479383@nixpkgs.nixlore.dev> <479383.patch.fffb803b6aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479383#discussion_r2689100642
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprdynamicmonitors/package.nix b/pkgs/by-name/hy/hyprdynamicmonitors/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.Version=${finalAttrs.version}"
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.Commit=unknown"
> +    "-X github.com/fiffeek/hyprdynamicmonitors/cmd.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

I think this is the more elegant way.
