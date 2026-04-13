From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: propagate streamImage's passthru
Date: Mon, 13 Apr 2026 21:23:24 +0000
Message-ID: <509625.rc3075902665@nixpkgs.nixlore.dev>
In-Reply-To: <509625.rc3075385344@nixpkgs.nixlore.dev>
References: <509625@nixpkgs.nixlore.dev> <509625.rc3075385344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509625#discussion_r3075902665
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -592,7 +592,7 @@ rec {
>      in
>      runCommand "${baseNameOf name}.tar${compress.ext}" {
>        inherit (stream) imageName;
> -      passthru = {
> +      passthru = stream.passthru // {

Indeed, it works. I don't know if that justifies not propagating `passthru` though (unless duplication).
