From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Wed, 06 May 2026 12:53:43 +0000
Message-ID: <517250.rc3195544381@nixpkgs.nixlore.dev>
In-Reply-To: <517250.rc3195302334@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev> <517250.rc3195302334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#discussion_r3195544381
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
> @@ -29,15 +46,45 @@ in
> [...]
> +
> +        wantedBy = cfg.applet.systemdTargets;
> +        partOf = cfg.applet.systemdTargets;
> +
> +        serviceConfig = {
> +          Type = "dbus";
> +          BusName = "org.blueman.Applet";
> +          ExecStart = "${pkgs.blueman}/bin/blueman-applet";

added the option
