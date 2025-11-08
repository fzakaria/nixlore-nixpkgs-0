From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Sat, 08 Nov 2025 13:41:20 +0000
Message-ID: <458794.rc2506925026@nixpkgs.nixlore.dev>
In-Reply-To: <458794.rc2506922517@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev> <458794.rc2506922517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#discussion_r2506925026
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -72,12 +72,32 @@ rec {
> [...]
> +        "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14="
> +      else
> +        "sha256-YvzWO1U3am4Nt5cQ+b5IJ23yeWx5ud1HCu1U0KoojLY=";
> +    persistencedSha256 =
> +      if stdenv.hostPlatform.system == "aarch64-linux" then
> +        "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg="
> +      else
> +        "sha256-qh8pKGxUjEimCgwH7q91IV7wdPyV5v5dc5/K/IcbruI=";

Can do either.

This is a bit of an oddball release, in that there's no aarch64 driver when there usually is alongside the x86_64 one.

I inlined the if/else because I figured next driver, when both release together as usual, it'd be easier to revert to just one.
