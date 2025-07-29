From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 29 Jul 2025 08:02:18 +0000
Message-ID: <429189.rc2238896011@nixpkgs.nixlore.dev>
In-Reply-To: <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2238896011
X-GitHub-Login: Mic92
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

Is this intended to run on Linux or on macOS? There is no such thing as kvm on macOS.
