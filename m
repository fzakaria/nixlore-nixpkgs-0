From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 18:32:27 +0000
Message-ID: <493708.rc2879887206@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2879887206
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +78,21 @@ in
>      environment = {
>        systemPackages = [ cfg.package ];
>        etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +
> +      etc."xdg/autostart/foot-server.desktop".source =

I can't really find prior art for this in nixpkgs, so I am wondering whether there is a better/proper way to do this…
