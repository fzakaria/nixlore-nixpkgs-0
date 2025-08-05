From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Tue, 05 Aug 2025 03:47:58 +0000
Message-ID: <430835.rc2253037547@nixpkgs.nixlore.dev>
In-Reply-To: <430835.rc2252778316@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.rc2252778316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2253037547
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -50,6 +49,10 @@ buildGoModule (finalAttrs: {
>        --replace-fail "/usr/bin/sing-box" "$out/bin/sing-box" \
>        --replace-fail "/bin/kill" "${coreutils}/bin/kill"
>      install -Dm444 -t "$out/lib/systemd/system/" release/config/sing-box{,@}.service
> +
> +    install -Dm444 release/config/sing-box.sysusers $out/lib/sysusers.d/sing-box.conf
> +    install -Dm444 release/config/sing-box.rules $out/share/polkit-1/rules.d/sing-box.rules

Looks like both files are fixed to the user sing-box.  And we can't vendor it easily for services.dbus.  Maybe it's better to just not allow custom user name.
