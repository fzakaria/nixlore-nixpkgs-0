From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Thu, 08 Jan 2026 23:33:25 +0000
Message-ID: <465906.rc2674253418@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2674253418
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -166,20 +190,33 @@ in
> [...]
> +            lib.nameValuePair file {
> +              source = "${cfg.passwordFilesLocation}/${file}";
> +              mode = "direct-symlink";
> +            }
> +          ) passwordFiles
> +        )
> +      else
> +        { };

Ah I just caught this when I looked over this change a final time. This would create weird merging effects and might lead to an unpopulated /etc. This needs to be implemented via `lib.mkIf` statements in a `lib.mkMerge`.
