From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: print error message in case of firmware mismatch
Date: Thu, 16 Jul 2026 21:02:03 +0000
Message-ID: <542691.rc3598897445@nixpkgs.nixlore.dev>
In-Reply-To: <542691.rc3598864583@nixpkgs.nixlore.dev>
References: <542691@nixpkgs.nixlore.dev> <542691.rc3598864583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542691#discussion_r3598897445
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
> @@ -91,7 +91,7 @@ pythonPackages.buildPythonApplication rec {
>        firmware/glasgow.ihex firmware/glasgow.ihex
>  
>      # Ensure the compiled firmware is exactly the same as the one shipped in the repo.
> -    cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex
> +    cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex || echo "Firmware doesn't reproduce!" && diff software/glasgow/hardware/firmware.ihex firmware/glasgow.ihex && exit 1

your code is cleaner. updated the PR.
