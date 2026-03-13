From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Fri, 13 Mar 2026 21:25:42 +0000
Message-ID: <495515.rc2933841609@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2933841609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  buildInputs = lib.optional stdenvNoCC.hostPlatform.isDarwin apple-sdk_15;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${lib.getExe finalAttrs.passthru.build-naive} build
> +    ${lib.getExe finalAttrs.passthru.build-naive} package --local
> +    ${lib.getExe finalAttrs.passthru.build-naive} package

This may not work for cross compilation?
