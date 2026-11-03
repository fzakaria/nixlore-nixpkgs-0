From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Tue, 03 Nov 2026 15:02:14 +0000
Message-ID: <567454.rc4456431828@nixpkgs.nixlore.dev>
In-Reply-To: <567454.patch.e79cf986b857@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.patch.e79cf986b857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4456431828
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -84,12 +86,11 @@ stdenv.mkDerivation {
> [...]
> -    cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
> -    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
> -    # people who want to use alpha build show override mihomo themselves. The alpha core entry was removed in clash-verge.
> +    ln -s ${service}/bin/clash-verge-service $out/bin/clash-verge-service
> +    ln -s ${lib.getExe mihomo} $out/bin/verge-mihomo
>      ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Verge/resources/geoip.dat
> -    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat
> +    ln -s ${v2ray-rules-dat}/share/v2ray/geosite.dat $out/lib/Clash\ Verge/resources/geosite.dat

This is intentional, because upstream's [`v2ray-rules-dat`](https://github.com/CHIZI-0618/v2ray-rules-dat) is close to `v2ray-rules-dat`, instead of `v2ray-domain-list-community`, and `v2ray-rules-dat` has some extra categories that many subscriptions rely on.
