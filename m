From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Fri, 04 Sep 2026 15:00:00 +0000
Message-ID: <559314.rc3935245535@nixpkgs.nixlore.dev>
In-Reply-To: <559314.rc3922445073@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev> <559314.rc3922445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#discussion_r3935245535
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -60,7 +53,7 @@ let
>            # We only include the out output here to avoid needing to include all
>            # other outputs in the installer tests as well
>            # We only need the udevadm command anyway
> -          pkgs.buildPackages.systemdMinimal.out
> +          config.systemd.package.out

> Then i do not understand why you need to modify the udev rule collection logic at all?

I **need** to do (1) ignore the check for tpm2_id because this rule is faulty upstream (this is fixed in the next systemd version though)  and I **want** to do (2) check for the `.rules` suffix because otherwise we would for example include the readme file from systemd's `lib/udev/rules.d`. 

Anyways I changed the behaviour so now it should work for cross builds again.
