From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Wed, 08 Oct 2025 16:14:48 +0000
Message-ID: <438725.rc2414390619@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc2404739146@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc2404739146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2414390619
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
> @@ -27,6 +30,16 @@ buildGoModule (finalAttrs: {
> [...]
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  postFixup = ''
> +    wrapProgram $out/bin/atlantis \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          bash
> +          git

Terraform version is managed by atlantis. Multiple projects can use different terraform versions.

https://www.runatlantis.io/docs/terraform-versions
