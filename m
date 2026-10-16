From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Fri, 16 Oct 2026 07:36:14 +0000
Message-ID: <574517.rc4292028769@nixpkgs.nixlore.dev>
In-Reply-To: <574517.patch.c6e495815103@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev> <574517.patch.c6e495815103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#discussion_r4292028769
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -27,18 +27,18 @@
> [...]
> +  enableRemote ? false,
>    enableShark ? true,
> -  enableSAR ? true,
> -  enableSegmentation ? true,
> -  enableStereoProcessing ? true,
> +  enableSAR ? false,
> +  enableSegmentation ? false,
> +  enableStereoProcessing ? false,

What's the difference in output size with everything activated vs everything deactivated? In build-time? 

There's a trade-off: everything that deviates from the default is (by default) not in the cache (except for the set of options used by pyotb of course). If an option is enabled virtually everywhere, we create a cache miss for everyone... I think it'd be good to have a rough idea of the consequences vs the benefits.
