From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:30 +0000
Message-ID: <481410.rc2702684718@nixpkgs.nixlore.dev>
In-Reply-To: <481410.patch.aa2c6a833e03@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.patch.aa2c6a833e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684718
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acpilight/package.nix b/pkgs/by-name/ac/acpilight/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace Makefile --replace udevadm true
>    '';
>  
> -  buildInputs = [ pyenv ];
> +  buildInputs = [ finalAttrs.pyenv ];

The `buildInputs` attribute is referenced using `finalAttrs.pyenv`, but there's no attribute named `pyenv` visible in the diff. This appears to be referencing an undefined attribute. The correct reference should likely be to a previously defined variable or package input.
