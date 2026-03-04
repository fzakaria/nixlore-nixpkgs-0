From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 00:25:45 +0000
Message-ID: <495417.rc2881162718@nixpkgs.nixlore.dev>
In-Reply-To: <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2881162718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tdarr.nix b/nixos/tests/tdarr.nix
> @@ -0,0 +1,108 @@
> [...]
> +        machine.succeed("getent group tdarr")
> +
> +    with subtest("data directories created with correct ownership"):
> +        machine.succeed("test -d /var/lib/tdarr")
> +        machine.succeed("test -d /var/lib/tdarr/server")
> +        machine.succeed("test -d /var/lib/tdarr/server/configs")
> +        machine.succeed("test -d /var/lib/tdarr/nodes/main")
> +        machine.succeed("test -d /var/lib/tdarr/nodes/main/configs")

We probably do not want to test every directory. If they ever change something, we must adjust the test.
