From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 26 Jul 2026 21:35:47 +0000
Message-ID: <521006.rc3653483427@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3646011646@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3646011646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3653483427
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netplan.nix b/nixos/tests/netplan.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +        # If testing the synamic, write out the fixture YAML file, and apply it
> +        if dynamic_config:
> +          with subtest("Run netplan apply to configure dynamic interfaces"):
> +            destination_filename = f"/run/netplan/{configfiles['dynamic']['filename']}"
> +            machine.copy_from_host_via_shell(configfiles['dynamic']['src'], destination_filename)
> +            machine.execute(f"chown root:root {destination_filename}")
> +            machine.execute(f"chmod 0700 {destination_filename}")

That's true, thanks for the suggestion!
