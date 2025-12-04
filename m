From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Thu, 04 Dec 2025 07:32:06 +0000
Message-ID: <465963.rc2587892378@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2587892378
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -90,6 +97,24 @@ in
> [...]
> +          name = "cockpit-plugins";
> +          paths = cfg.plugins ++ [ cfg.package ];
> +          pathsToLink = [ "/share/cockpit" ];
> +        }
> +      }/share/cockpit";
> +
> +      # Add plugins dependencies
> +      "cockpit/path".source = "${

Nitpick, but maybe it should be `cockpit/bin`?
