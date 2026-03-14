From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sat, 14 Mar 2026 02:35:55 +0000
Message-ID: <495515.rc2934534215@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc2933848248@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc2933848248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2934534215
X-GitHub-Login: Prince213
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

Yes, we can always apply it.
