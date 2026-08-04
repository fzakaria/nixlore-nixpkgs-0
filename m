From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Tue, 04 Aug 2026 09:12:46 +0000
Message-ID: <544193.rc3710988775@nixpkgs.nixlore.dev>
In-Reply-To: <544193.rc3710683810@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.rc3710683810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3710988775
X-GitHub-Login: tfc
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

That sounds super interesting. I am happy to implement this or collab.
