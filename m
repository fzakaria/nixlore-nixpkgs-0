From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Sun, 31 May 2026 16:54:16 +0000
Message-ID: <486572.rc3330594013@nixpkgs.nixlore.dev>
In-Reply-To: <486572.rc3330548497@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.rc3330548497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3330594013
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -775,6 +775,11 @@ let
>        DEVTMPFS = yes;
>  
>        UNICODE = yes; # Casefolding support for filesystems
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isPower {

Let me expand on that I guess…

For booting, there needs to be a HFS+ (or apparently HFS) partition with some special *magic* applied to it. #488831 would end up using HFS+ for our ISOs, but I don't yet know what would happen if you were to install a system to disk and boot from that. I imagine these settings would still be necessary there though.

Now AFAIU, booting from HFS should work the same way, and would presumably run into the same requirement. I'm not sure if `xorriso` can produce such an installer, and I have no real reason to mess with that since my G5 supports HFS+. My machine is also busy with a world rebuild right now, so doing any testing there is gonna take some days…

When it comes to booting an installed system though, the user will be taking care of the partition format, and they could *maybe* select HFS there. I got a spare disk for my machine recently, so I could give that a try some time… I think actually installing NixOS will need further module changes first though, and I would prolly work on those with HFS+ as the intended boot partition format before trying with HFS.

Can drop `HFS_FS` for now and re-add it later if desired - doesn't *look* like it's a requirement for `HFSPLUS_FS`.
