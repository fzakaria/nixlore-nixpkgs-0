From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Wed, 18 Nov 2026 13:11:36 +0000
Message-ID: <582772.rc4614436245@nixpkgs.nixlore.dev>
In-Reply-To: <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4614436245
X-GitHub-Login: tebriel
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

This is the [default](https://github.com/NixOS/nixpkgs/blob/ccff1e9c208a40d09b4c83bcd9f89d9e983faeb7/doc/hooks/versionCheckHook.section.md?plain=1#L33) we can skip specifying it.
