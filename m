From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Sun, 26 Jul 2026 10:22:39 +0000
Message-ID: <544193.rc3652270410@nixpkgs.nixlore.dev>
In-Reply-To: <544193.patch.325e6b233175@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.patch.325e6b233175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3652270410
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
> @@ -0,0 +1,452 @@
> [...]
> +              exec ${lib.getExe vzCfg.package} "$config"
> +            ''} $out/bin/run-${config.system.name}-vm
> +          '';
> +    }
> +
> +    (lib.mkIf vzCfg.vsockSSH.enable {
> +      # sshd has no vsock listener, so systemd owns the socket and hands it each connection.
> +      systemd.sockets.vzvm-ssh = {

I think this is redundant?  `systemd-ssh-generator` will create a vsock listener for sshd when it detects we're running in a VM.

We're already even using that for the ssh vsock backdoor. for the NixOS test driver. Works today. We even have a test that verifies that this is the case.

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nixos-test-driver/ssh-backdoor.nix

systemd should detect that the instance is running under Apple's virtualization.framework correctly since
https://github.com/systemd/systemd/pull/24419
