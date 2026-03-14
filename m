From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sat, 14 Mar 2026 02:33:46 +0000
Message-ID: <495515.rc2934532275@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc2933855978@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc2933855978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2934532275
X-GitHub-Login: Prince213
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

In `preBuild` the files are copied to go module vendor directory provide matching header files and, for `withStaticCronet`, `.a` files.  The `.so` files are not used.

Here we only link the file when `!withStaticCronet`, which means the program tries to find the `.so` at runtime.
