From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable ARM64_PMEM
Date: Sun, 21 Dec 2025 18:11:10 +0000
Message-ID: <473038.rc2638006944@nixpkgs.nixlore.dev>
In-Reply-To: <473038.rc2638005884@nixpkgs.nixlore.dev>
References: <473038@nixpkgs.nixlore.dev> <473038.rc2638005884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473038#discussion_r2638006944
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1353,6 +1351,8 @@ let
>          X86_PLATFORM_DRIVERS_DELL = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "5.12" yes);
>          X86_PLATFORM_DRIVERS_HP = lib.mkIf stdenv.hostPlatform.isx86 (whenAtLeast "6.1" yes);
>  
> +        ARM64_PMEM = lib.mkIf (stdenv.hostPlatform == "aarch64-linux") yes;

Done! Though I will note that it's probably worthwhile to standardize this on the rest of the file as well since I see both plenty
