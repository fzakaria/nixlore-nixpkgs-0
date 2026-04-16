From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Thu, 16 Apr 2026 08:10:19 +0000
Message-ID: <509697.rc3091671903@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3091671903
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/devShell.nix b/pkgs/stdenv/devShell.nix
> @@ -0,0 +1,29 @@
> [...]
> +  devShell' = drv.overrideAttrs (prev: {
> +    name = "${drv.name}-env";
> +    # builder = getEnv;
> +    args = [ "-c" "${getEnv}/bin/get-env ${drv.builder} > $out" ];
> +    __isDevShell = true;
> +  });
> +  devShell =
> +    if drv.__structuredAttrs then

This reimplements https://github.com/NixOS/nix/blob/1380e07d22890dbb5aa3e5bd504d2ae82d483142/src/nix/develop.cc#L254-L262 verbatim, but the if/else doesn't make sense to me.
