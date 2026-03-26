From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Catask: init at 2.7.0 and module
Date: Thu, 26 Mar 2026 20:51:33 +0000
Message-ID: <483167.rc2997606181@nixpkgs.nixlore.dev>
In-Reply-To: <483167.patch.28e075150e18@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev> <483167.patch.28e075150e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167#discussion_r2997606181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/catask/default.nix b/nixos/modules/services/web-apps/catask/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +          chown ${cfg.user}:${cfg.group} "${cfg.workDir}"
> +          cd "${cfg.workDir}"
> +          for i in ${cfg.package}/share/catask/*
> +          do
> +            if [ "$i" = "${cfg.package}/share/catask/static" ]; then
> +                mkdir -p "${cfg.workDir}/static"
> +                cp -R --update=none "$i/" "${cfg.workDir}/"
> +                chown -R ${cfg.user}:${cfg.group} "${cfg.workDir}/static"

If we copy without preserving ownership we probably only need the cp, but maybe tmpfiles can do that, too?
