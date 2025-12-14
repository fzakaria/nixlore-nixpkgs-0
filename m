From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:37:29 +0000
Message-ID: <470593.rc2617353292@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617353292
X-GitHub-Login: doronbehar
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

If `gopass` is added to the above this should be removed of course.
