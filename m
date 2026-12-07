From: "skilletfun" <skilletfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opdshelf: add package and module
Date: Mon, 07 Dec 2026 09:00:20 +0000
Message-ID: <597860.rc4822958913@nixpkgs.nixlore.dev>
In-Reply-To: <597860.rc4819052535@nixpkgs.nixlore.dev>
References: <597860@nixpkgs.nixlore.dev> <597860.rc4819052535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597860#discussion_r4822958913
X-GitHub-Login: skilletfun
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

Yes, we can check xml is valid and has correct title. I use python instead of xmllint because its easier to read.
