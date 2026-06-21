From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: use setup.sh script in setup_cmd
Date: Sun, 21 Jun 2026 03:21:25 +0000
Message-ID: <533752.rc3447845886@nixpkgs.nixlore.dev>
In-Reply-To: <533752.rc3447706706@nixpkgs.nixlore.dev>
References: <533752@nixpkgs.nixlore.dev> <533752.rc3447706706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533752#discussion_r3447845886
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -46,7 +46,7 @@ let
>      xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
>      xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
>      x_cmd = lib.optionalString xcfg.enable xserverWrapper;
> -    setup_cmd = dmcfg.sessionData.wrapper;

Right. We should find out why setup.sh is loaded by ly. When `setup_cmd` is set, the default /etc/setup.sh mustn't be loaded. 
The wrapper contains env initialization, desktop files searching and etc, which is really important.
