From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Mon, 02 Mar 2026 20:50:09 +0000
Message-ID: <495050.c3986841062@nixpkgs.nixlore.dev>
In-Reply-To: <495050@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#issuecomment-3986841062
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm not able to reproduce that build error on darwin. Tried setting sandbox = relaxed.
> 
> Is the output from when `sandbox = false` already in the store? Because then it won't build at all without `--check` (as the output path is the same).
> 
> It builds for me when `sandbox = false`, but only because an error happens to contain the version number:
> 
> ```
> Successfully managed to find version 0.0.420 in the output of the command /nix/store/jf7h8n3w5vxv08nnvkry35ycs3wcc9vy-github-copilot-cli-0.0.420/bin/copilot --version
> Error creating package directory: /var/empty/.copilot/pkg/darwin-arm64/0.0.420
> Failed to extract bundled package: Error: EPERM: operation not permitted, mkdir '/var/empty/.copilot'
>     at async Object.mkdir (node:internal/fs/promises:861:10)
>     at async Eu (sea-loader.js:8:51942)
>     at async yu (sea-loader.js:8:53569) {
>   errno: -1,
>   code: 'EPERM',
>   syscall: 'mkdir',
>   path: '/var/empty/.copilot'
> }
> Finished versionCheckPhase
> ```
> 
> Looks like it needs a writable homedir on Darwin? The below works when `sandbox = false`, but not sure if you may prefer to condition the extra stuff on being on Darwin, use testers.testVersion instead, or just disable doInstallCheck on Darwin.
> 
> ```
> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> index 8d6a4d4131a1..bdb4e2d85119 100644
> --- a/pkgs/by-name/gi/github-copilot-cli/package.nix
> +++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -5,6 +5,7 @@
>    fetchurl,
>    makeBinaryWrapper,
>    versionCheckHook,
> +  writableTmpDirAsHomeHook,
>  }:
> 
>  let
> @@ -40,7 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
>        --add-flags "--no-auto-update"
>    '';
> 
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
>    doInstallCheck = true;
> 
>    passthru.updateScript = ./update.sh;
> ```

Thanks for the helpful context. Tried chasing down the OpenSSL errors but then I started running into Keychain errors. Just going to disable the version check on Darwin.
