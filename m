From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] version-cli: init at 0.1.0
Date: Thu, 02 Oct 2025 12:53:42 +0000
Message-ID: <447980.rc2398743672@nixpkgs.nixlore.dev>
In-Reply-To: <447980.patch.37eac107349d@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev> <447980.patch.37eac107349d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980#discussion_r2398743672
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
> +  };
> +
> +  vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +    install -Dm644 man/version.1 $out/share/man/man1/version.1

```suggestion
    installManPage man/version.1
```

Needs `installShellFiles` in `nativeBuildInputs`
