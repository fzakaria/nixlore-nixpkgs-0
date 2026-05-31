From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Sun, 31 May 2026 16:29:26 +0000
Message-ID: <486572.rc3330563738@nixpkgs.nixlore.dev>
In-Reply-To: <486572.rc3330548497@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.rc3330548497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3330563738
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

I only have 64-bit POWER hardware, and `isPower` is included under that.

Did you mean specifically the built-in HFS support, since the line right below it also builds-in HFS+ support?
