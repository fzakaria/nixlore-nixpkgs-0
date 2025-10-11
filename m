From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/bird-lg: init
Date: Sat, 11 Oct 2025 08:24:05 +0000
Message-ID: <447460.rc2422608279@nixpkgs.nixlore.dev>
In-Reply-To: <447460.patch.40af8b4641fb@nixpkgs.nixlore.dev>
References: <447460@nixpkgs.nixlore.dev> <447460.patch.40af8b4641fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447460#discussion_r2422608279
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bird-lg.nix b/nixos/tests/bird-lg.nix
> @@ -0,0 +1,83 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("bird-lg-frontend.service")
> +    machine.wait_for_unit("bird-lg-proxy.service")

you probably want to add a 
```
machine.wait_for_open_port(8000)
machine.wait_for_open_port(8001)
```

to reduce the potential for flakiness
