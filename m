From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Fri, 13 Mar 2026 21:27:28 +0000
Message-ID: <495515.rc2933848248@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2933848248
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -30,20 +39,45 @@ buildGoModule (finalAttrs: {
> [...]
> +    pushd vendor/github.com/sagernet/cronet-go
> +    chmod -R u+w .
> +    cp -r ${cronet-go}/ .
> +    ${lib.optionalString (!withStaticCronet) ''
> +      patch -p1 < ${./cronet-go.patch}
> +      substituteInPlace internal/cronet/loader_unix.go \
> +        --subst-var out
> +    ''}

The patch can be applied unconditionally?
