From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 13:40:53 +0000
Message-ID: <469788.rc2610634832@nixpkgs.nixlore.dev>
In-Reply-To: <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2610634832
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix
> @@ -40,37 +45,35 @@ import ../make-test-python.nix (
> [...]
> -        ];
> +        services.${rancherDistro} = {
> +          enable = true;
> +          role = "server";
> +          package = rancherPackage;
> +          disable = disabledComponents;
> +          images = coreImages ++ [ pauseImage ];
> +          nodeIP = config.networking.primaryIPAddress;

Why is this required?
