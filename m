From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opdshelf: add package and module
Date: Sun, 06 Dec 2026 21:54:17 +0000
Message-ID: <597860.rc4819052535@nixpkgs.nixlore.dev>
In-Reply-To: <597860.patch.2c88c1f17683@nixpkgs.nixlore.dev>
References: <597860@nixpkgs.nixlore.dev> <597860.patch.2c88c1f17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597860#discussion_r4819052535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opdshelf.nix b/nixos/tests/opdshelf.nix
> @@ -0,0 +1,14 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ skilletfun ];
> +
> +  nodes.machine.services.opdshelf.enable = true;
> +
> +  testScript = ''
> +    machine.wait_for_unit("opdshelf.service")
> +    machine.wait_for_open_port(3000)
> +    machine.succeed("curl --fail http://localhost:3000/")

Can we check some basic content if it might be correctly working?
