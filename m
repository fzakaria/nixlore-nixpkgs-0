From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Tue, 04 Aug 2026 08:26:19 +0000
Message-ID: <544193.rc3710683810@nixpkgs.nixlore.dev>
In-Reply-To: <544193.patch.c08c053f2691@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.patch.c08c053f2691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3710683810
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/nix-builder-vz-vm.nix b/nixos/modules/profiles/nix-builder-vz-vm.nix
> @@ -0,0 +1,90 @@
> [...]
> +    virtualisation.vz.consoleLog = lib.mkDefault "./console.log";
> +
> +    # Our raw image must keep the `.qcow2` name nix-darwin's `ephemeral` wipes; vzvm checks
> +    # the magic bytes and refuses a genuine leftover qcow2 rather than misreading it.
> +    virtualisation.vz.diskImage = "./${config.networking.hostName}.qcow2";
> +
> +    # authorized keys come via virtiofs. fix uid and mode for sshd's ownership checks.
> +    systemd.services.copy-builder-keys = {

Note to self: This can be done way cleaner with a systemd credential passed by the hypervisor

e.g. https://github.com/NixOS/nixpkgs/pull/543333 adds support to configure the root's ssh key.

We can do something similar here. But I'll file that as a follow-up PR once linked PR lands.
