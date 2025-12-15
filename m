From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Mon, 15 Dec 2025 03:52:48 +0000
Message-ID: <470593.rc2617853350@nixpkgs.nixlore.dev>
In-Reply-To: <470593.rc2617353292@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.rc2617353292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617853350
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-hibp/package.nix b/pkgs/by-name/go/gopass-hibp/package.nix
> @@ -32,7 +41,18 @@ buildGoModule (finalAttrs: {
> [...]
> -      --prefix PATH : "${lib.makeBinPath [ gopass ]}"
> +      --prefix PATH : "${gopass.wrapperPath}"
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    gopass

It’s here because we need to initialize the gopass repo manually in `preVersionCheck`
