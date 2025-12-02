From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Tue, 02 Dec 2025 18:03:05 +0000
Message-ID: <466509.rc2582279311@nixpkgs.nixlore.dev>
In-Reply-To: <466509.patch.016fb4b0180e@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.patch.016fb4b0180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2582279311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/meshtasticd.nix b/nixos/tests/networking/meshtasticd.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    with subtest("Test meshtasticd service"):
> +      machine.wait_for_unit("meshtasticd.service")
> +      machine.wait_for_open_port(${builtins.toString mainPort})
> +      machine.wait_for_open_port(${builtins.toString webPort})
> +      machine.succeed("curl -fvvv -Ls http://localhost:${builtins.toString webPort}")

Is there some static content we can assert?
