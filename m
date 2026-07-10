From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 16:59:41 +0000
Message-ID: <526624.rc3560620378@nixpkgs.nixlore.dev>
In-Reply-To: <526624.rc3560310165@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.rc3560310165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3560620378
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
> @@ -29,6 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postFixup = lib.optionalString useWrappedDaemon ''
> +    files=($out/share/systemd/user/*)
> +
> +    for file in ''${files[*]}; do
> +      substituteInPlace $file \
> +        --replace "$out/libexec/oo7-daemon" "/run/wrappers/bin/oo7-daemon"
> +    done
> +  '';

You're right, I didn't notice the dbus file was also a symlink to oo7-daemon.service (it would have been easier if `cosmic-files` was able to identify symlinks lol)
