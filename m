From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 26 Jul 2026 21:03:02 +0000
Message-ID: <508608.rc3653427026@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3653427026
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -111,6 +156,12 @@ in
>          assertion = !(cfg.static && config.system.switch.enable);
>          message = "You cannot use `services.userborn.static = true` with switchable configurations, it is ONLY indended for appliance images with fully static user IDs";
>        }
> +      {
> +        assertion =

See my other comments: please remove. Static files are only generated at build-time if the static option is enabled.
