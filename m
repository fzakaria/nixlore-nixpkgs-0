From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.gtkttk: init at 0.9
Date: Tue, 03 Mar 2026 13:53:41 +0000
Message-ID: <496063.rc2878402617@nixpkgs.nixlore.dev>
In-Reply-To: <496063.patch.a016be1d6e45@nixpkgs.nixlore.dev>
References: <496063@nixpkgs.nixlore.dev> <496063.patch.a016be1d6e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496063#discussion_r2878402617
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix b/pkgs/development/tcl-modules/by-name/gt/gtkttk/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # For some reason, this directory is not found automatically
> +    "-I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
> +    # Tk's private headers are required
> +    "-I/build/tk${tk.version}/generic/ttk"

Ideally we should use `$NIX_BUILD_TOP` like it's done here

https://github.com/NixOS/nixpkgs/blob/9298c7553c18f230e3e56709217c3959eaa7d098/pkgs/by-name/mo/moltenvk/package.nix#L129-L131

 Or a relative path if that works.
