From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 06 Oct 2025 00:11:02 +0000
Message-ID: <438725.rc2404739146@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2404739146
X-GitHub-Login: h7x4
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

Should the terraform client be added here as well?

https://github.com/runatlantis/atlantis/blob/94dfea4184348e6f793b2dfe05d5d81f79182a27/server/core/terraform/tfclient/terraform_client.go#L586
