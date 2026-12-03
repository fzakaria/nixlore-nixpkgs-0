From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel/common-config: fix build on i686
Date: Thu, 03 Dec 2026 20:40:47 +0000
Message-ID: <597165.rc4791175249@nixpkgs.nixlore.dev>
In-Reply-To: <597165.patch.4a97e9ae936c@nixpkgs.nixlore.dev>
References: <597165@nixpkgs.nixlore.dev> <597165.patch.4a97e9ae936c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597165#discussion_r4791175249
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -182,7 +182,7 @@ let
>        X86_INTEL_LPSS = yes;
>        X86_INTEL_PSTATE = yes;
>        X86_AMD_PSTATE = yes;
> -      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
> +      AMD_PMF_UTIL_SUPPORT = lib.mkIf stdenv.hostPlatform.is64bit (whenAtLeast "7.3" yes);

OK, so the dep chain here is CONFIG_AMD_PMF_UTIL_SUPPORT -> CONFIG_AMD_PMF -> CONFIG_AMD_SFH_HID -> CONFIG_X86_64, so this might just be better off as `option yes` because there's a bunch of places where this could break.
