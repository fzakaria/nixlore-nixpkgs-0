From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: 0.26.0 -> 0.36.0
Date: Thu, 28 May 2026 10:21:59 +0000
Message-ID: <525151.rc3317071641@nixpkgs.nixlore.dev>
In-Reply-To: <525151.patch.ac4c3a042723@nixpkgs.nixlore.dev>
References: <525151@nixpkgs.nixlore.dev> <525151.patch.ac4c3a042723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525151#discussion_r3317071641
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
> @@ -61,7 +72,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    '';
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  doInstallCheck = true;
> +  # TODO: Investigate why this is no longer working.
> +  # It happened in 0.34.1 (https://github.com/TypedDevs/bashunit/compare/0.34.0...0.34.1)
> +  doInstallCheck = false;

fixes the `versionCheckHook`
```suggestion
  preInstallCheck = ''
    export HOME=$(mktemp -d)
  '';

  nativeInstallCheckInputs = [
    gnugrep
    versionCheckHook
  ];
  
  versionCheckKeepEnvironment = "HOME PATH";
  doInstallCheck = true;
```
