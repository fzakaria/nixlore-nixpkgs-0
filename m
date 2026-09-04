From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: enable strictDeps, structuredAttrs, use tag
Date: Fri, 04 Sep 2026 14:01:29 +0000
Message-ID: <559898.rc3934742973@nixpkgs.nixlore.dev>
In-Reply-To: <559898.rc3934726599@nixpkgs.nixlore.dev>
References: <559898@nixpkgs.nixlore.dev> <559898.rc3934726599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559898#discussion_r3934742973
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
> @@ -11,12 +11,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      hash = "sha256-Y2iBWSOYPCliGsy1rMBBsCT9imzGpgEWJgJHebN/jUA=";
>    };
>  
> +  strictDeps = true;
> +
>    doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
>  
> +  __structuredAttrs = true;

I prefer to have `strictDeps` just below the various `*Input` lists (because it affects how the inputs are treated), and `__structuredAttrs` just above meta since in many cases it doesn't affect much so I don't like to draw much attention to it, but I'm happy to move them. Give me a minute.

Edit: too slow - I see it's queued to merge already.
