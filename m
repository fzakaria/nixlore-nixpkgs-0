From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sun, 30 Nov 2025 20:55:36 +0000
Message-ID: <465906.rc2574832527@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2574832527
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -51,12 +54,24 @@ in
> [...]
> +      default = false;
> +      description = ''
> +        Whether to generate the password files at build time and store them directly
> +        in the system closure, without requiring any services at boot time.
> +
> +        This is mostly intended for embedded appliance-style environments that only
> +        have passwordless users and want to use an immutable `/etc`.
> +      '';

Please make it even more explicit: it's not about utility but about security. Using the static mode and still updating the system is a major security issue.
