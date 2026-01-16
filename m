From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Fri, 16 Jan 2026 18:12:42 +0000
Message-ID: <480696.rc2699510466@nixpkgs.nixlore.dev>
In-Reply-To: <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2699510466
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,140 @@
> [...]
> +          "No configuration provided for Drasl. "
> +          + "Please set `services.drasl.settings` or "
> +          + "`settings.drasl.settingsFile`.";
> +      }
> +    ];
> +    systemd.services.drasl = {
> +      description = "Drasl";
> +      after = [ "network.target" ];

this should be after `network-online.target` and `nss-lookup.target` too, since Drasl will try to resolve/contact fallback API servers on startup, depending on configuration.
