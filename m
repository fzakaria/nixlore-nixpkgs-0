From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Mon, 20 Apr 2026 17:12:40 +0000
Message-ID: <511014.rc3112417811@nixpkgs.nixlore.dev>
In-Reply-To: <511014.patch.fabbba0b45cc@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev> <511014.patch.fabbba0b45cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#discussion_r3112417811
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
> @@ -79,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;
> +

```suggestion

  passthru.updateScript = ./update.sh;
```
