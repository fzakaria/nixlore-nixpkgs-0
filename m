From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker-server: 3.9.0 -> 3.10.0
Date: Mon, 29 Sep 2025 13:38:39 +0000
Message-ID: <447015.rc2388020648@nixpkgs.nixlore.dev>
In-Reply-To: <447015.patch.e5504f90deb7@nixpkgs.nixlore.dev>
References: <447015@nixpkgs.nixlore.dev> <447015.patch.e5504f90deb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447015#discussion_r2388020648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
> @@ -8,13 +12,21 @@ buildGoModule {
> [...]
>    subPackages = "cmd/cli";
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    env.CGO_ENABLED = 0;
> +  postInstall = ''
> +    ${common.postInstall}
> +    installShellCompletion --cmd woodpecker-cli \

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd woodpecker-cli \
```
