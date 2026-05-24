From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 20:01:19 +0000
Message-ID: <453557.rc3295226369@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295226369
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/login-nosuid.nix b/nixos/tests/login-nosuid.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  node.pkgsReadOnly = false;
> +
> +  nodes.machine =
> +    { pkgs, lib, ... }:
> +    {
> +      boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;

Do we need to test multiple kernels here, by the way? I shouldn’t think it’d be very kernel‐dependent.
