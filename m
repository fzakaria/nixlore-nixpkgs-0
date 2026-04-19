From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Sun, 19 Apr 2026 20:39:03 +0000
Message-ID: <509495.rc3107473826@nixpkgs.nixlore.dev>
In-Reply-To: <509495.patch.0c3df06508aa@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev> <509495.patch.0c3df06508aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#discussion_r3107473826
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fli/default.nix b/pkgs/development/python-modules/fli/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "fli" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # Required to avoid breaking cross builds
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

```suggestion
  postInstall = lib.optionalString (
    # Required to avoid breaking cross builds
    (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
    
    # Shell  not supported.
    # ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/...-python3.14-flights-0.8.4/share/bash-completion/completions/fli.bash' does not exist or has zero size
    || stdenv.hostPlatform.isDarwin
  ) ''
```
