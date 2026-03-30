From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Mon, 30 Mar 2026 01:52:39 +0000
Message-ID: <504544.rc3007158515@nixpkgs.nixlore.dev>
In-Reply-To: <504544.rc3007149424@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.rc3007149424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007158515
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
> @@ -76,6 +81,36 @@ stdenv.mkDerivation (
> [...]
> +            ''
> +              ${lib.getExe program} ${toString flags} | source
> +            '';
> +      in
> +      {
> +        shellInit =
> +          shell:
> +          if shellInitFlags == null then

I don't mean that, I just don't understand what the purpose of `shellInitFlags` is.
