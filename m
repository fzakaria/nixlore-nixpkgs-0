From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: 4.1.10 -> 4.2.1
Date: Sun, 26 Apr 2026 02:19:24 +0000
Message-ID: <509040.rc3142869333@nixpkgs.nixlore.dev>
In-Reply-To: <509040.patch.dd64cb0a6d34@nixpkgs.nixlore.dev>
References: <509040@nixpkgs.nixlore.dev> <509040.patch.dd64cb0a6d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509040#discussion_r3142869333
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
> @@ -56,6 +63,10 @@ buildGoModule (finalAttrs: {
>      ldflags+=" -X github.com/OpenListTeam/OpenList/v4/internal/conf.GitCommit=$(<COMMIT)"
>    '';
> 
> +  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
> +  '';

This will still have effects after the package is built?

Also, does this fix installCheck?
