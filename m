From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Mon, 06 Oct 2025 18:47:50 +0000
Message-ID: <449173.rc2407957203@nixpkgs.nixlore.dev>
In-Reply-To: <449173.patch.401e2b5e843b@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev> <449173.patch.401e2b5e843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#discussion_r2407957203
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
> @@ -3,58 +3,84 @@
> [...]
> -    # Test authentication to the webservice.
> -    parser = TokenParser()
> -    parser.feed(machine.succeed('curl -f -X GET http://localhost/index.php?mainmenu=login&username=root'))
> -    machine.succeed(f'curl -f -X POST http://localhost/index.php?mainmenu=login&token={csrf_token}&username=root&password=hunter2')
> -  '';
> +      for machine in (nginx_mysql, h2o_postgresql):
> +        # Sanity checks on URLs.
> +        machine.succeed("curl -fL http://localhost/index.php")

These don’t cost much & add sanity. I found them helpful.
