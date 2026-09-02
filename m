From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: rotate all configured log files
Date: Wed, 02 Sep 2026 14:12:02 +0000
Message-ID: <558041.rc3915019085@nixpkgs.nixlore.dev>
In-Reply-To: <558041.rc3912602950@nixpkgs.nixlore.dev>
References: <558041@nixpkgs.nixlore.dev> <558041.rc3912602950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558041#discussion_r3915019085
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -503,9 +503,32 @@ in
> [...]
> +        create = "640 ${cfg.user} ${cfg.group}";
> +        rotate = 5;
> +        compress = true;
> +        delaycompress = true;
> +        nomail = true;
> +        postrotate = ''
> +          ${getExe' pkgs.systemd "systemctl"} kill --kill-whom=main --signal=USR2 pihole-ftl.service 2>/dev/null || true
> +        '';

Yes, I'd be happy if you left that first link in the code so the next person reading it won't have to go scouring the docs :)
