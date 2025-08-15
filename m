From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Fri, 15 Aug 2025 00:24:14 +0000
Message-ID: <433364.rc2277995604@nixpkgs.nixlore.dev>
In-Reply-To: <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2277995604
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "collectl";
> +  version = "4.3.20.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sharkcz";
> +    repo = finalAttrs.pname;

Avoid interpolating the `pname` attribute. Ideally, a downstream user can change the `pname` attribute using `overrideAttrs` without altering the output of the derivation in any way.
