From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Thu, 31 Jul 2025 22:22:45 +0000
Message-ID: <426978.rc2246498529@nixpkgs.nixlore.dev>
In-Reply-To: <426978.rc2217921417@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.rc2217921417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2246498529
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
> @@ -31,27 +33,43 @@ let
> [...]
> -      sha256 = "sha256-3yjIGzN+/moP2OVGDIAy4zPqUroSjx3c2mJjdZGhTsY=";
> +      rev = "f83671d17ea67e335b34f8028a7e6d78bca735d7";
> +      sha256 = "sha256-FiZdwzsaMhS+5EYTcVU1LVax2H1FidQw97xZklNH2R4=";
>      };
>  
> -    nativeBuildInputs = [ gtk3 ];
> +    # This gets stuck on fixup for some reason. Please help.
> +    dontFixup = true;

I agree there shouldn't be anything too important in the fixup phase. I don't remember what the default fixup phase includes, but the most important stuff relates to executables, which we don't have in this package.

Disabling the fixup phase should be fine if we tweak the comment to mention it a) struggles with the sheer number of files in the package and b) probably doesn't have anything too important for this package.

If it turns out there is stuff we need in the fixup phase, (maybe some permission/owner fixes?), then we can instead explicitly define `fixupPhase` ourselves and run whatever stuff _is_ relevant.

If so, that'd look something like:
```nix
fixupPhase = ''
  runHook preFixup

  # Do something...

  runHook postFixup
'';
```

---

Maybe we also want to open an issue? _Something_ in the fixup phase is buggy or inefficient; it shouldn't take 20m for any reasonable package!
