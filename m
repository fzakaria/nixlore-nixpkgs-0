From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 11:16:03 +0000
Message-ID: <468537.rc2596239864@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596209403@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596209403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596239864
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      mkdir -p $out/opt/smfp-common/scanner/.usedby/
> +      cp -r . $out
> +    '';
> +  });
> +
> +  # Contains a fopen() wrapper for finding the firmware package
> +  wrapperLibName = "libsane-smfp-wrapper.so";
> +  wrapperLib = stdenv.mkDerivation {

I'm not sure, I"ve seen bubblewrap when researching for a solution, and I believe that it's for binaries (executables), not for libraries.  If I'm wrong, I'm glad to be corrected. 

There are some similar packages, I've taken inspiration from. Namely, 
[dell-command-configure](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/dell-command-configure/), which performs exactly the same thing with black-magic patching. and another one [samsung-unified-linux-driver_1_00_36](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36). The latter uses a module with some environment.etc settings, but I've discovered this exact package when the work was done (I've looked into drivers from [misc/cups/drivers/samsung](https://github.com/NixOS/nixpkgs/tree/master/pkgs/misc/cups/drivers/samsung) at first), and the comment about problems didn't inspire me to rewrite the package right away (and it would be a tad harder to test it, because at the moment I just include the hp-uld.nix in my configuration with a pkgs.callPackage).
