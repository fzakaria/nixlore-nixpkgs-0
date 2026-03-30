From: "aslibman" <aslibman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Mon, 30 Mar 2026 01:51:06 +0000
Message-ID: <504544.rc3007155862@nixpkgs.nixlore.dev>
In-Reply-To: <504544.rc3007149424@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.rc3007149424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007155862
X-GitHub-Login: aslibman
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

Maybe I misunderstood [your comment](https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007035416) in the other thread, but I thought we wanted to remove the check from `bat.nix`, which would necessitate pushing the handling for no shell init code to the extras package itself.
