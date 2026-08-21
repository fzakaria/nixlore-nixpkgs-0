From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 21 Aug 2026 01:52:51 +0000
Message-ID: <524420.rc3826696269@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3826696269
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pelican-panel.nix b/nixos/tests/pelican-panel.nix
> @@ -0,0 +1,39 @@
> [...]
> +      machine.wait_for_unit("pelican-queue.service")
> +
> +    with subtest("web server is reachable on configured port"):
> +      machine.wait_for_open_port(8080)
> +
> +    with subtest("login page is served by PHP-FPM"):
> +      machine.succeed(
> +        "curl http://localhost:8080/auth/login | grep 'Pelican'"

```suggestion
        "curl http://localhost:8080/login | grep 'Pelican'"
```
The login page appears to have moved since this test was created, causing it to fail. This fixes that.
