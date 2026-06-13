From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Sat, 13 Jun 2026 19:46:22 +0000
Message-ID: <516105.rc3408515900@nixpkgs.nixlore.dev>
In-Reply-To: <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3408515900
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
> @@ -25,6 +29,11 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  preBuild = ''
> +    cp -r ${web.frpc} web/frpc/dist
> +    cp -r ${web.frps} web/frps/dist
> +  '';
> +
>    passthru.tests = {
>      frp = nixosTests.frp;

```suggestion
    frp = nixosTests.frp;
    inherit web;
```

This is a small trick, so you can iterate on just the dashboard.
