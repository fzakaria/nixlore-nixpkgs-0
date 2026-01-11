From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 22:18:06 +0000
Message-ID: <474456.rc2680401576@nixpkgs.nixlore.dev>
In-Reply-To: <474456.rc2679536094@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.rc2679536094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2680401576
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -962,13 +962,6 @@ with pkgs;
>  
>    opnplug = adlplug.override { type = "OPN"; };
>  
> -  aegisub = callPackage ../by-name/ae/aegisub/package.nix (
> -    {
> -      luajit = luajit.override { enable52Compat = true; };
> -    }
> -    // (config.aegisub or { })

I saw the description but that didn't make it clear. Now I see this can be used by setting `nixpkgs.config.aegisub`, for a moment I believed this is a non-existent NixOS module.
This change is okay then, technically it's breaking but from a quick search no one configured it.
