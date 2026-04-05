From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 16:56:44 +0000
Message-ID: <501051.rc3037094620@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037094620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/yamtrack.nix b/nixos/tests/web-apps/yamtrack.nix
> @@ -0,0 +1,33 @@
> [...]
> +      machine.wait_for_open_port(80) # nginx
> +
> +      res = machine.succeed("curl http://localhost -L")
> +      assert "Yamtrack" in res
> +
> +      res = machine.succeed("curl http://localhost/static/css/main.css")
> +      assert "font-family" in res
> +  '';

Please use the nix test helpers as otherwise the script probably just fails with nonsensical error.
