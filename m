From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: allow passt-based networking
Date: Mon, 22 Dec 2025 11:08:25 +0000
Message-ID: <473249.rc2639518329@nixpkgs.nixlore.dev>
In-Reply-To: <473249.patch.4c2cdc08df3a@nixpkgs.nixlore.dev>
References: <473249@nixpkgs.nixlore.dev> <473249.patch.4c2cdc08df3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473249#discussion_r2639518329
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libvirtd.nix b/nixos/tests/libvirtd.nix
> @@ -59,16 +59,22 @@
> [...]
>        with subtest("check if nixos install iso boots, network and autostart works"):
> +        # The guest runs sshd on port 22. We use passt-based networking to
> +        # forward guest port 22 to host port 2222 and `nc -z` to assert that
> +        # the host port can only be connected to once the guest is running.
> +        virthost.fail("nc -z localhost 2222")
>          virthost.succeed(
> -          "virt-install -n nixos --osinfo nixos-unstable --memory 1024 --graphics none --disk `find ${nixosInstallISO}/iso -type f | head -n1`,readonly=on --import --noautoconsole --autostart"
> +          "virt-install -n nixos --osinfo nixos-unstable --memory 1024 --graphics none --network default --network passt,portForward=2222:22 --disk `find ${nixosInstallISO}/iso -type f | head -n1`,readonly=on --import --noautoconsole --autostart"

Adding `--network default` is necessary now since it was impliclit as long as no other `--network` argument was provided. But this is now the case and the `ping -c 1 nixos` test would otherwise fail.
