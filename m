From: "karlprieb" <karlprieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 14:40:11 +0000
Message-ID: <460730.rc2523734192@nixpkgs.nixlore.dev>
In-Reply-To: <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2523734192
X-GitHub-Login: karlprieb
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

Maybe these should be optional, including the `smartmontools` package.
For those who are not interested in SMART stats these settings are not needed and the security aspect we had before can be kept.
