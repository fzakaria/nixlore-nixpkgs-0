From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Fri, 24 Jul 2026 14:25:03 +0000
Message-ID: <521006.rc3646011646@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3646011646
X-GitHub-Login: frederictobiasc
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

```suggestion
            machine.succeed(f"chown root:root {destination_filename}")
            machine.succeed(f"chmod 0700 {destination_filename}")
```

I see no advantage of swallowing errors here. In case chown/chmod fails e.g. due to wrong path, etc. this will turn up much later and will be harder to debug.
