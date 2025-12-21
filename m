From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable ARM64_PMEM
Date: Sun, 21 Dec 2025 18:21:24 +0000
Message-ID: <473038.rc2638015136@nixpkgs.nixlore.dev>
In-Reply-To: <473038.rc2638005884@nixpkgs.nixlore.dev>
References: <473038@nixpkgs.nixlore.dev> <473038.rc2638005884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473038#discussion_r2638015136
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1353,6 +1351,8 @@ let
>          X86_PLATFORM_DRIVERS_DELL = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "5.12" yes);
>          X86_PLATFORM_DRIVERS_HP = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "6.1" yes);
>  
> +        ARM64_PMEM = lib.mkIf (stdenv.hostPlatform == "aarch64-linux") yes;

The groundwork to a better kconfig integration is slowly getting there :)
