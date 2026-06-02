From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Tue, 02 Jun 2026 17:22:54 +0000
Message-ID: <486572.rc3343138998@nixpkgs.nixlore.dev>
In-Reply-To: <486572.rc3330548497@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.rc3330548497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3343138998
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

Well… I'll prolly still leave `HFS_FS` dropped for now, until I can actually try that out *much later* and see how it behaves ^^*"*.

> I thought Apple only used 32-bit.

The last series of POWER systems that they released, the G5 series (2003 - 2006), had 64-bit IBM PPC970 CPU(s) in them: PowerMac G5 desktop, iMac G5 AIO, Xserve G5 rack server.
