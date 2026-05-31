From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Sun, 31 May 2026 16:17:12 +0000
Message-ID: <486572.rc3330548497@nixpkgs.nixlore.dev>
In-Reply-To: <486572.patch.48d00af90d70@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.patch.48d00af90d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3330548497
X-GitHub-Login: alyssais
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

Does 64-bit POWER also need this?
