From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 26 Oct 2026 15:16:51 +0000
Message-ID: <495715.rc4378969842@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r4378969842
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
> @@ -15,10 +16,15 @@ stdenvNoCC.mkDerivation rec {
>      hash = "sha256-GR1KHiQ1lTOmU8eAPR2pxUlMpWiW2EDMG78VDjELxDU=";
>    };
>  
> +  nativeBuildInputs = [ installFonts ];
> +
> +  preInstall = ''
> +    rm -r fonts/TTF

Why? Please explain in a Nix comment.
