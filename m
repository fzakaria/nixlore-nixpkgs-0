From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 8.4.1
Date: Sun, 05 Apr 2026 04:23:41 +0000
Message-ID: <468937.rc3036386246@nixpkgs.nixlore.dev>
In-Reply-To: <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
References: <468937@nixpkgs.nixlore.dev> <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468937#discussion_r3036386246
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -184,6 +185,10 @@ buildGoModule {
> [...]
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
>    passthru = {
>      inherit frontend collectors;
>    };

```suggestion
  passthru = {
    inherit
      azurehoundSources
      collectors
      frontend
      sharphoundSrc
      ;
    updateScript = ./update.sh;
  };
```
