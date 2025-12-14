From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:43:48 +0000
Message-ID: <470593.rc2617356906@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617356906
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
> @@ -32,7 +37,18 @@ buildGoModule (finalAttrs: {
> [...]
> -      --prefix PATH : "${lib.makeBinPath [ gopass ]}"
> +      --prefix PATH : "${gopass.wrapperPath}"
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    gopass

And here too - I'm not sure about removing `gopass` from wrapper's `$PATH`.
