From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 15 Mar 2026 15:14:11 +0000
Message-ID: <494568.rc2936879557@nixpkgs.nixlore.dev>
In-Reply-To: <494568.rc2936860785@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.rc2936860785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2936879557
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,154 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
> +
> +    systemd.services.kvrocks = {

There is indeed one in the repository, but it hasn't been updated in 3 years, and the quality doesn't look high.
https://github.com/apache/kvrocks/blob/unstable/utils/systemd/kvrocks.service
