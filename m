From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 09:54:42 +0000
Message-ID: <477797.rc2675548951@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675548951
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  preConfigure = ''
> +    export CFLAGS="$NIX_CFLAGS_COMPILE -I. -I./base"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/netgen \
> +      --prefix TCLLIBPATH " " "$out/lib/netgen/tcl" \
> +      --prefix LD_LIBRARY_PATH : "${

I don't know if TCLLIBPATH is needed, but I can tell you for certain LD_LIBRARY_PATH REALLY shouldn't. The binary should already be linked against these exact libraries as part of the build process. If it actually needs LD_LIBRARY_PATH, that means something is probably wrong with the build process.
