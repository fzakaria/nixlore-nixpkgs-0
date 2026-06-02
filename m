From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Adjust config to allow booting of installer ISO on ppc64
Date: Tue, 02 Jun 2026 15:31:29 +0000
Message-ID: <486572.rc3342437646@nixpkgs.nixlore.dev>
In-Reply-To: <486572.rc3330548497@nixpkgs.nixlore.dev>
References: <486572@nixpkgs.nixlore.dev> <486572.rc3330548497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486572#discussion_r3342437646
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

No, I just meant I thought maybe this should be a `Power32` check, because I thought Apple only used 32-bit. Evidently I was wrong!
