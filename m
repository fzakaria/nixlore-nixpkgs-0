From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Mon, 05 Oct 2026 21:37:19 +0000
Message-ID: <567698.rc4189094514@nixpkgs.nixlore.dev>
In-Reply-To: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4189094514
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    machine.succeed("cp -r ${bstPlugins.src} /tmp/src && chmod -R u+w /tmp/src")
> +    machine.succeed(
> +        "cd /tmp/src && HOME=/root PYTHONPATH=${pythonEnv}/${pkgs.python3.sitePackages}"
> +        # The `pip` source plugin looks for a `pip`-capable Python by name
> +        # (`python3`, `python3.12`, ...) on PATH, and picks up the test

This seems like an impurity, no?
