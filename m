From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 23:43:22 +0000
Message-ID: <527821.rc3516643450@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435535357@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435535357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516643450
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +            "${getExe cfg.package} ${configPaths} start";
> +
> +          Restart = "on-failure";
> +          DynamicUser = true;
> +          UMask = "0077";
> +          LimitNOFILE = 524288;
> +
> +          StateDirectory = "iocaine";

after reading through @mweinelt's review and checking my own state directory, it does make more sense to just make it not configurable at all
