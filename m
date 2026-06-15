From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Mon, 15 Jun 2026 23:17:32 +0000
Message-ID: <516105.rc3417125526@nixpkgs.nixlore.dev>
In-Reply-To: <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3417125526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
> @@ -25,8 +27,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  preBuild = ''
> +    cp -r ${web.frpc} web/frpc/dist
> +    cp -r ${web.frps} web/frps/dist
> +  '';
> +
>    passthru.tests = {
>      frp = nixosTests.frp;
> +    inherit web;

Oops, now it is in `tests`, move it one level up, directly into passthru.
