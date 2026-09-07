From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-c8y-cli: init at 2.56.0
Date: Mon, 07 Sep 2026 17:47:24 +0000
Message-ID: <560884.rc3951796782@nixpkgs.nixlore.dev>
In-Reply-To: <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev> <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884#discussion_r3951796782
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # c8y reads config from $HOME and may look for user-installed extensions;
> +    # keep it away from both so generation is reproducible.
> +    export HOME=$(mktemp -d)

```suggestion
```
lets put writableTmpDirAsHomeHook in `nativeBuildInputs` instead
