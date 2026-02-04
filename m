From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Wed, 04 Feb 2026 23:15:40 +0000
Message-ID: <434658.rc2766372270@nixpkgs.nixlore.dev>
In-Reply-To: <434658@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2766372270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pyroscope.nix b/nixos/tests/pyroscope.nix
> @@ -0,0 +1,18 @@
> [...]
> +      services.pyroscope.enable = true;
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("pyroscope.service")
> +    machine.wait_for_open_port(4040)
> +    machine.succeed("curl --fail http://localhost:4040/")
> +  '';

This test is very basic. Either we expand it to accept data or remove it.
