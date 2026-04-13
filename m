From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 19:37:40 +0000
Message-ID: <509346.rc3075366066@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074893200@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074893200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3075366066
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +        after = [ "linkding-setup.service" ];
> +        requires = [ "linkding-setup.service" ];
> +
> +        serviceConfig = commonServiceConfig // {
> +          Type = "exec";
> +          ExecStart = "${lib.getExe' pkg "uwsgi"} --ini ${uwsgiIni}";
> +          Restart = "on-failure";
> +          RestartSec = "5s";

I think that's a good idea
