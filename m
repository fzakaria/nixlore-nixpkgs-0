From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:01:45 +0000
Message-ID: <429189.rc2241426798@nixpkgs.nixlore.dev>
In-Reply-To: <429189.rc2238896011@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.rc2238896011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2241426798
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix b/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix
> @@ -0,0 +1,352 @@
> [...]
> +        }
> +        ''
> +          mkdir -p $out/bin
> +          ln -s ${config.system.build.toplevel} $out/system
> +          ln -s ${hostPkgs.writeScript "run-nixos-vm" startVM} $out/bin/run-${config.system.name}-vm
> +        '';
> +    virtualisation.qemu.options = [
> +      "-enable-kvm" # ??

I think these settings will not work on macOS hosts, though? That would significantly diminishes the usefulness given the fact that you’d need macOS to build a nix‐darwin configuration to run in the VMs to begin with. We have `darwin.linux-builder` to solve that bootstrapping problem one way, but it’s less tractable the other way around. It’s also not really practical to get cloud Macs running Linux.
