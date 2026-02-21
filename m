From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Sat, 21 Feb 2026 22:11:24 +0000
Message-ID: <491160.rc2836722250@nixpkgs.nixlore.dev>
In-Reply-To: <491160.patch.4799c4d297b1@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.patch.4799c4d297b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2836722250
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
> @@ -264,7 +264,7 @@ stdenv.mkDerivation (
>              # Have to double-wrap it...
>              installPhase = oa.installPhase + ''
>                wrapProgram $out/bin/update-source-version \
> -                --add-flag '--file=${lib.strings.removeSuffix "/common.nix" __curPos.file}/default.nix'
> +                --add-flag '--file=pkgs/servers/mir/default.nix'

Does this work? Did you mean `${pkgs.path}`?
