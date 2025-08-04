From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Mon, 04 Aug 2025 23:19:00 +0000
Message-ID: <430835.rc2252778316@nixpkgs.nixlore.dev>
In-Reply-To: <430835.patch.d41641601594@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.patch.d41641601594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2252778316
X-GitHub-Login: NickCao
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

These rules only works if sing-box is running under the sing-box user, maybe we shouldn't allow users to customize the user/group name.
