From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Fri, 13 Mar 2026 21:29:24 +0000
Message-ID: <495515.rc2933855978@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2933855978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -54,10 +88,12 @@ buildGoModule (finalAttrs: {
>  
>      install -Dm444 release/config/sing-box.rules $out/share/polkit-1/rules.d/sing-box.rules
>      install -Dm444 release/config/sing-box-split-dns.xml $out/share/dbus-1/system.d/sing-box-split-dns.conf
> +  ''
> +  + lib.optionalString (withNaiveOutbound && !withStaticCronet) ''
> +    ln -s "${cronet-go}/lib/${go.GOOS}_${go.GOARCH}/libcronet.so" "$out/lib/"

`cronet-go` is both copied above and linked here? This would leave us with two copies of the same .so.
