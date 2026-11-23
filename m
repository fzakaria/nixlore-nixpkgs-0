From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] amazon-ec2-utils: name EBS volumes with nvme-cli
Date: Mon, 23 Nov 2026 08:47:29 +0000
Message-ID: <590319.rc4663526316@nixpkgs.nixlore.dev>
In-Reply-To: <590319.patch.aab09f7b0823@nixpkgs.nixlore.dev>
References: <590319@nixpkgs.nixlore.dev> <590319.patch.aab09f7b0823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590319#discussion_r4663526316
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh b/pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh
> @@ -0,0 +1,13 @@
> +#!/usr/bin/env bash
> +# Prints the device name an EBS volume is attached as, such as xvda, as ebsnvme-id -u does.
> +
> +# ebsnvme-id waits up to the kernel's default admin command timeout, 60 seconds.
> +id_ctrl=$(@timeout@ 60 @nvme@ amzn id-ctrl "$1") || exit

Okay you replace python with bash. but for appliance images we need to get rid of bash too. We didn't achieve anything. what is your goal? How do I know this is implementing the same as the python code? Putting a maintenance burden on us that I have no interest in having.

Please submit this to upstream instead.

But if the goal is to have appliance images; find a way to get this into systemd/hwdb instead.

This is not the play.
