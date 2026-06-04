From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: fix Paths_ references on aarch64-darwin
Date: Thu, 04 Jun 2026 08:56:29 +0000
Message-ID: <526202.rc3354740740@nixpkgs.nixlore.dev>
In-Reply-To: <526202@nixpkgs.nixlore.dev>
References: <526202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526202#discussion_r3354740740
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -419,6 +413,15 @@ self: super:
> [...]
> +    # Remove references to other libraries on aarch64-darwin
> +    hadolint = overrideCabal (old: {
> +      postInstall = ''
> +        remove-references-to -t ${self.ShellCheck} "$out/bin/hadolint"
> +
> +        ${old.postInstall or ""}
> +      '';
> +    }) (justStaticExecutables super.hadolint);

```suggestion
    }) super.hadolint;
```

Both overlays apply at the same time for darwin, so no need to repeat the `justStaticExecutables`.
