From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd/machinectl: add systemd-vmspawn tests
Date: Sat, 11 Apr 2026 06:37:21 +0000
Message-ID: <506751.rc3067700799@nixpkgs.nixlore.dev>
In-Reply-To: <506751.rc3063929142@nixpkgs.nixlore.dev>
References: <506751@nixpkgs.nixlore.dev> <506751.rc3063929142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506751#discussion_r3067700799
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -51,16 +56,62 @@ let
> [...]
> +      boot.loader.grub.enable = false;
> +
> +      services.openssh.enable = true;
> +
> +      # the vmspawn credential dropin executes sshd and expects ExecSearchPath to be set.
> +      # https://github.com/systemd/systemd/blob/v259.3/src/vmspawn/vmspawn.c#L2662
> +      # improvement: this dropin should be moved to a NixOS module
> +      systemd.services."sshd-vsock@" = {

Good idea, I create #508855
