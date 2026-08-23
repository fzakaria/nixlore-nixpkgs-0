From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:56:59 +0000
Message-ID: <537338.rc3839322890@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839322890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -297,6 +314,52 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      ln -s ../libexec/koboldcpp/koboldcpp "$out/bin/koboldcpp"
>    '';
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = effectiveStdenv.buildPlatform.canExecute effectiveStdenv.hostPlatform;
> +  versionCheckProgramArg = "--version";
> +
> +  postInstallCheck = lib.concatStringsSep "\n" [

Can't we just use multiline strings with lib.optionalString and keep the comments inline? That is simpler, makes less formatting changes and that one rebuild does not matter, we are gonna rebuild this often anyhow.
