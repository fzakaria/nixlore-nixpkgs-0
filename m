From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Thu, 04 Dec 2025 19:29:08 +0000
Message-ID: <465906.rc2590310425@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2590310425
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -83,8 +103,20 @@ in
> [...]
> +        assertion = (immutableEtc && !cfg.static) -> (cfg.passwordFilesLocation != "/etc");
> +        message = "When `system.etc.overlay.mutable = false` and `services.userborn.static = false`, `services.userborn.passwordFilesLocation` cannot be set to `/etc`";
> +      }
> +      {
> +        assertion = cfg.static -> cfg.passwordFilesLocation == "/etc";
> +        message = "When `services.userborn.static = true`, `services.userborn.passwordFilesLocation` must be set to `/etc`";
> +      }
> +      {

I would also remove this assertion. You actually could use it with mutableUsers. As long as useradd correctly assigns new UIDs at run time, this is fine.
