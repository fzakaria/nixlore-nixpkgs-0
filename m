From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 18:18:12 +0000
Message-ID: <460730.rc2524469608@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2523734192@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2523734192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2524469608
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -74,17 +75,40 @@ in
> [...]
> +
> +        # Device access for SMART monitoring
> +        DevicePolicy = "closed";
> +        DeviceAllow = [
> +          "block-blkext rw"
> +          "block-sd rw"
> +          "char-nvme rw"
> +        ];

Having an option for this is definitely a good idea, but I’m not entirely sure whether it should default to `true` or `false`.

Pros of setting it to `true` by default:

- Improves discoverability of Beszel’s features.
- Prevents potential warnings if Beszel tries to access a disk without the proper permissions.
- Could alert users to disk issues they might not have been aware of.

Pros of setting it to `false` by default:

- Avoids interfering with users’ drive sleep schedules, which can be important for some setups.
