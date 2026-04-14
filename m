From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: propagate streamImage's passthru
Date: Tue, 14 Apr 2026 14:06:57 +0000
Message-ID: <509625.rc3080045876@nixpkgs.nixlore.dev>
In-Reply-To: <509625.rc3075385344@nixpkgs.nixlore.dev>
References: <509625@nixpkgs.nixlore.dev> <509625.rc3075385344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509625#discussion_r3080045876
X-GitHub-Login: drupol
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

I don't have a real strong opinion to be honest, I was just mentioning that it was already available just in case you missing it, nothing else.
