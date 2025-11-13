From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 15:05:49 +0000
Message-ID: <460730.rc2523815934@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2523734192@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2523734192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2523815934
X-GitHub-Login: arunoruto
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

Agreed, adding an option for such a purpose would be ideal or somehow manage it via env variables. I will look into this later.
