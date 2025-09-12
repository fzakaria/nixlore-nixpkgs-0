From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 02:40:51 +0000
Message-ID: <440251.rc2342799869@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342486226@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342486226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342799869
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +282,63 @@ in
> [...]
> +            ];
> +            wantedBy = [ "multi-user.target" ];
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RemainAfterExit = true;
> +              ExecStart = pkgs.writeShellScript "tpm2-udev-trigger.sh" ''
> +                stateDir=/var/lib/tpm2-udev-trigger
> +                mkdir -p $stateDir

This directory contains a `hash.txt` file containing the hash of the udev rules that the tpm2 module installs. My intention was that the directory and the file within would exist indefinitely.

If that directory or file within were deleted at any point, the only consequence would be that the next time you restarted or switched configurations you would do a udev trigger change on any tpm devices, whether or not the udev rules changed. We could alternatively not track the hash at all, and simply do a udev trigger change on tpm devices unconditionally on every restart or configuration switch. I made it conditional because I noticed that none of the other modules that install udev rules trigger a change, so I surmised there may be a reason to avoid it when possible, though I do not know what.

It's not really related to any of the other directories. It's state of the tpm2 nixos module itself, as opposed to state or configuration used by the tpm2 software.

On a side note, I suspect that NixOS could actually use a general mechanism to trigger udev changes when udev rules change, as the issue that motivated this applies would apply to other devices/udev rules as well. But that seemed a bigger lift than I wanted to get into on my first PR.
