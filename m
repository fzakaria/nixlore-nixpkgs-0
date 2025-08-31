From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: Fix flags
Date: Sun, 31 Aug 2025 11:12:26 +0000
Message-ID: <438688.rc2312411392@nixpkgs.nixlore.dev>
In-Reply-To: <438688.rc2312398156@nixpkgs.nixlore.dev>
References: <438688@nixpkgs.nixlore.dev> <438688.rc2312398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438688#discussion_r2312411392
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -26,12 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-xB3AHg9t/X8vw5p7ohFQ+WuMjb1P8DAP3pROiwWkVPs=";
>    };
>  
> -  env.NIX_CFLAGS_COMPILE = toString [
> +  env.CFLAGS = toString [
>      "-Wno-error"
>      "-Wno-error=discarded-qualifiers" # for Linux 4.19 compatibility

These are for 4.19 *plus*. The kernel module is filled with `const` mismatches and signedness mismatches like these.
