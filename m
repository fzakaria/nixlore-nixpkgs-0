From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 01:03:33 +0000
Message-ID: <583440.rc4544990963@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4544990963
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ghostfolio.nix b/nixos/tests/ghostfolio.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("ghostfolio.service")
> +    machine.wait_for_open_port(3333)
> +    machine.succeed("curl --fail http://127.0.0.1:3333/api/v1/health")
> +  '';

```suggestion
  testScript =
  { nodes, ... }:
  let
    port = nodes.machine.services.ghostfolio.settings.PORT;
  in
  ''
    machine.wait_for_unit("ghostfolio.service")
    machine.wait_for_open_port(${toString port})
    machine.succeed("curl --fail http://127.0.0.1:${toString port}/api/v1/health")
  '';
```
