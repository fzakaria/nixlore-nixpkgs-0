From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 00:25:25 +0000
Message-ID: <495417.rc2881161821@nixpkgs.nixlore.dev>
In-Reply-To: <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2881161821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tdarr.nix b/nixos/tests/tdarr.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    with subtest("disabled node should not have a service"):
> +        machine.fail("systemctl is-enabled tdarr-node-secondary.service")
> +
> +    with subtest("user and group created"):
> +        machine.succeed("getent passwd tdarr")
> +        machine.succeed("getent group tdarr")
> +

The units likely won't even start without it, so we don't really need to test this.
