From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 26 Jul 2026 21:34:37 +0000
Message-ID: <521006.rc3653481439@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3645919752@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3645919752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3653481439
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netplan.nix b/nixos/tests/netplan.nix
> @@ -0,0 +1,142 @@
> [...]
> +        networking.networkmanager.enable = true;
> +        networking.netplan.install = true;
> +        networking.netplan.enable = true;
> +        networking.netplan.configFiles = {
> +          ${fixtures.static.cfgs.NetworkManager.filename} =
> +            builtins.readFile fixtures.static.cfgs.NetworkManager.src;
> +        };
> +        virtualisation.cores = 4;

I had added this to make running tests faster during development, I can remove it
