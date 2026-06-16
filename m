From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Tue, 16 Jun 2026 14:31:47 +0000
Message-ID: <516105.rc3421572008@nixpkgs.nixlore.dev>
In-Reply-To: <516105.rc3417125526@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.rc3417125526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3421572008
X-GitHub-Login: epireyn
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

My bad, fixing this asap. Thanks for your awareness.
