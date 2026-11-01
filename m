From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] metube: init at 2026.04.09
Date: Sun, 01 Nov 2026 18:48:34 +0000
Message-ID: <508774.rc4436894394@nixpkgs.nixlore.dev>
In-Reply-To: <508774.patch.5219d337a133@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev> <508774.patch.5219d337a133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774#discussion_r4436894394
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
> @@ -0,0 +1,134 @@
> [...]
> +      PORT = lib.mkDefault "8081";
> +      STATE_DIR = "/var/lib/metube";
> +      TEMP_DIR = "/tmp";
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.settings.DOWNLOAD_DIR} 0755 ${cfg.user} ${cfg.group} - -"
> +    ];

Please use [`systemd.tmpfiles.settings`](https://search.nixos.org/options?channel=26.05&query=systemd.tmpfiles.settings&type=options#show=option%253Asystemd.tmpfiles.settings) for this.

If I recall correctly, `systemd.tmpfiles.rules` entries which create files/directories aren't getting removed if the entry gets removed.
