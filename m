From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 01:55:58 +0000
Message-ID: <495515.rc2870183165@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2870183165
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  buildInputs = lib.optional stdenvNoCC.hostPlatform.isDarwin apple-sdk_15;
> +
> +  patches = lib.optional stdenvNoCC.hostPlatform.isDarwin ./libresolv.patch;
> +  postPatch = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
> +    substituteInPlace naiveproxy/src/build/config/mac/BUILD.gn \
> +      --replace-fail @libresolv@ ${lib.getInclude darwin.libresolv}
> +  '';

nit: put it after `src`
