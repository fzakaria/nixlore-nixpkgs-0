From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 10:12:41 +0000
Message-ID: <468537.rc2596209403@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596209403
X-GitHub-Login: Yarny0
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

As I understand, the wrapper ensures that when the binary driver files try to `fopen()` some of its files with hardcoded paths, those are redirected to the paths inside the nix package.

Maybe this can also be accomplished with bubblewrap, i.e., wrap those binaries with neat `bwrap` calls that ensure that those files are visible at those hardcoded paths.

If that works, I would expect it to be much less complex than compiling a library that overrides `fopen`, that is, the package could be structured like most others (normal derivation that pull is the binary source archive directly via `srv = fetchurl ...` and adds the bubblewraps somewhere in `postFixup`.
