From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 13:04:52 +0000
Message-ID: <540077.rc3740718111@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.1a0c1946acf6@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.1a0c1946acf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3740718111
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/grimmory.nix b/nixos/tests/web-apps/grimmory.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit('grimmory.service')
> +
> +    machine.wait_for_open_port(6060)
> +    machine.succeed('curl -s --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","email":"admin@example.com","name":"Admin","password":"password"}\' http://localhost:6060/api/v1/setup')
> +  '';

This test currently only tests the API of grimmory, it might be useful to test that the embedded javascript frontend is also functional.


```suggestion
    machine.success('curl -s --fail http://localhost:6060/login')
  '';
```
