From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: fix build on i686
Date: Thu, 03 Dec 2026 18:28:42 +0000
Message-ID: <597158.rc4789481236@nixpkgs.nixlore.dev>
In-Reply-To: <597158.rc4789460669@nixpkgs.nixlore.dev>
References: <597158@nixpkgs.nixlore.dev> <597158.rc4789460669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597158#discussion_r4789481236
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -182,7 +182,7 @@ let
>        X86_INTEL_LPSS = yes;
>        X86_INTEL_PSTATE = yes;
>        X86_AMD_PSTATE = yes;
> -      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
> +      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" (option yes);

```
GOT: make[1]: Leaving directory '/build/linux-7.3.7/build'
GOT: make: Leaving directory '/build/linux-7.3.7'
warning: unused option: ACPI_FPDT
warning: unused option: ACPI_HMAT
error: unused option: AMD_PMF_UTIL_SUPPORT
warning: unused option: BOUNCE
warning: unused option: CRC32_SELFTEST
```
