From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 19:12:17 +0000
Message-ID: <493708.rc2880016458@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2879887206@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2879887206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2880016458
X-GitHub-Login: Elec3137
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

I haven't been able to find a better way.
I think the foot server is a special case where we want it to only startup if we have a graphical session, and yet it's also not specific to any desktop. Therefore, just putting it into xdg autostart makes sense, making it avaliable when needed given the desktop implements it.
