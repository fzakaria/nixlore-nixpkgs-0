From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] amazon-ec2-utils: name EBS volumes with nvme-cli
Date: Mon, 23 Nov 2026 09:10:34 +0000
Message-ID: <590319.rc4663736889@nixpkgs.nixlore.dev>
In-Reply-To: <590319.rc4663526316@nixpkgs.nixlore.dev>
References: <590319@nixpkgs.nixlore.dev> <590319.rc4663526316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590319#discussion_r4663736889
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

Okay but if we're gonna maintain our own re-implementation of upstream code I don't want to be on the hook for maintaining bash I didn't write either way.
