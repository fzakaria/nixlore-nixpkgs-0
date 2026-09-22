From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elk: init at 1.0.1; nixos/elk: init
Date: Tue, 22 Sep 2026 14:37:25 +0000
Message-ID: <557977.rc4072877329@nixpkgs.nixlore.dev>
In-Reply-To: <557977.patch.af7d4e258350@nixpkgs.nixlore.dev>
References: <557977@nixpkgs.nixlore.dev> <557977.patch.af7d4e258350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557977#discussion_r4072877329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/elk.nix b/nixos/tests/web-apps/elk.nix
> @@ -0,0 +1,27 @@
> [...]
> +  testScript = ''
> +    machine.wait_for_unit("elk.service")
> +    machine.wait_for_open_port(3000)
> +    machine.succeed("curl --fail http://localhost:3000/")
> +    machine.succeed(
> +        "systemctl show elk.service --property=Environment | grep -F 'NUXT_PUBLIC_DEFAULT_SERVER=mastodon.social'"
> +    )
> +  '';

We do not need to check if the module system works here.

```suggestion
    machine.succeed("curl --fail http://localhost:3000/")
  '';
```

Also can we check something specific? Is there some healthcheck endpoint?
