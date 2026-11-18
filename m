From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Wed, 18 Nov 2026 14:32:04 +0000
Message-ID: <582772.rc4615597394@nixpkgs.nixlore.dev>
In-Reply-To: <582772.rc4614436245@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.rc4614436245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4615597394
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -184,8 +180,20 @@ buildGoModule {
>        --set BHE_COLLECTORS_BASE_PATH ${collectors}
>    '';
>  
> -  passthru = {
> -    inherit frontend collectors;
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Right, that was changed to not try `--help` first anymore.
