From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib: 2.1.6 -> 2.1.9; indi-3rdparty: 2.1.6.2 -> 2.1.9
Date: Tue, 10 Feb 2026 01:06:32 +0000
Message-ID: <472825.rc2785284753@nixpkgs.nixlore.dev>
In-Reply-To: <472825.rc2768541805@nixpkgs.nixlore.dev>
References: <472825@nixpkgs.nixlore.dev> <472825.rc2768541805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472825#discussion_r2785284753
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -127,9 +127,16 @@ let
> [...]
> -      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
> +      platforms = [
> +        "armv7l-linux"
> +        "aarch64-linux"
> +        "x86_64-linux"
> +      ];
> +      # autopatchelf does not work with Mach-O universal binaries
> +      broken = stdenv.isDarwin;

Yes it does. I got now darwin building as much as I could. Not sure if it will run though.
