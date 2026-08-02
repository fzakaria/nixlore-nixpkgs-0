From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 08:15:32 +0000
Message-ID: <547487.rc3698367855@nixpkgs.nixlore.dev>
In-Reply-To: <547487.rc3696823753@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.rc3696823753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3698367855
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -202,6 +241,35 @@ let
> [...]
> +              server.succeed("grep -q '${forgejoBin}' ${authKeys}")
> +              server.succeed("grep -q '${forgejoBin}' ${authPrincipals}")
> +
> +              # Simulate the upgrade + GC scenario: stop, wipe both files, start.
> +              server.systemctl("stop forgejo.service")
> +              server.execute("rm -f ${authKeys} ${authPrincipals}")
> +              server.fail("test -e ${authKeys}")
> +              server.fail("test -e ${authPrincipals}")

replaced with `succeed`, but without `-f` flag to `rm`.
