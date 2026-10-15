From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Thu, 15 Oct 2026 20:37:23 +0000
Message-ID: <574509.rc4288024378@nixpkgs.nixlore.dev>
In-Reply-To: <574509.patch.1304fdf1d8bf@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev> <574509.patch.1304fdf1d8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#discussion_r4288024378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -76,6 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)
> +    # The e2e tests start interactive bash, which sources the host's
> +    # /etc/bashrc where the build is not sandboxed (the darwin default).
> +    # The NixOS/nix-darwin one resets PATH, so the shell integration runs the
> +    # system atuin instead of the one under test and no output is captured.

```suggestion
    # The e2e tests start an interactive bash, which sources the host's
    # /etc/bashrc when the build is not sandboxed (the darwin default).
    # The nix-darwin config resets PATH, so if the user has atuin installed,
    # the shell integration runs the system atuin instead of the one currently building
    # and no output is captured.
```
