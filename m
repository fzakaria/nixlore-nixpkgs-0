From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 10:00:50 +0000
Message-ID: <477797.rc2675567657@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675567657
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "--with-tcl=${tcl}/lib"
> +    "--with-tk=${tk}/lib"
> +    "--x-includes=${libX11.dev}/include"
> +    "--x-libraries=${libX11.out}/lib"
> +  ];
> +
> +  preConfigure = ''
> +    export CFLAGS="$NIX_CFLAGS_COMPILE -I. -I./base"

Can you ensure that this is needed? Also, NIX_CFLAGS_COMPILE here is redundant because env.NIX_CFLAGS_COMPILE has a backdoor to the compiler regardless of how the configure script is run.
