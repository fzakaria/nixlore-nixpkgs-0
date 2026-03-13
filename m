From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/xscreensaver: init
Date: Fri, 13 Mar 2026 20:27:03 +0000
Message-ID: <462242.rc2933611168@nixpkgs.nixlore.dev>
In-Reply-To: <462242.rc2928733456@nixpkgs.nixlore.dev>
References: <462242@nixpkgs.nixlore.dev> <462242.rc2928733456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462242#discussion_r2933611168
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xscreensaver/sonar.nix b/nixos/modules/programs/xscreensaver/sonar.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +  config = lib.mkIf cfg.enable {
> +    security.wrappers.sonar = {
> +      capabilities = "cap_net_raw+ep";
> +      owner = "root";
> +      group = "root";
> +      source = pkgs.writeShellScript "sonar-fakeroot" ''
> +        ${lib.getExe pkgs.fakeroot} ${globalCfg.package}/libexec/xscreensaver/sonar "$@"

Yep, thanks
