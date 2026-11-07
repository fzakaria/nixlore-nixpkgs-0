From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: fix build with system libs
Date: Sat, 07 Nov 2026 09:45:03 +0000
Message-ID: <584295.rc4501163709@nixpkgs.nixlore.dev>
In-Reply-To: <584295.patch.99eba594e17c@nixpkgs.nixlore.dev>
References: <584295@nixpkgs.nixlore.dev> <584295.patch.99eba594e17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584295#discussion_r4501163709
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
> @@ -33,7 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ libgit2 ];
> +
>    # TODO: Upstream also provides Elvish and PowerShell completions,
>    # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
>    postInstall = ''

Prevent issues during cross-compilation
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
