From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Tue, 11 Nov 2025 18:30:37 +0000
Message-ID: <453248.rc2515239873@nixpkgs.nixlore.dev>
In-Reply-To: <453248.rc2512370296@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev> <453248.rc2512370296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#discussion_r2515239873
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
> @@ -34,30 +35,35 @@ buildGoModule rec {
> [...]
> -  postInstall = lib.concatMapStringsSep "\n" (bin: ''
> -    export bin=''$${bin}
> -    export outputBin=bin
> +  postInstall = lib.concatMapStringsSep "\n" (
> +    bin:
> +    ''
> +      export bin=''$${bin}
> +      export outputBin=bin

I did not write the original derivation, but that part was me, iirc I had found that the script does `${!outputBin}` and used it as an "input method" for this variable haha :sweat_smile:
