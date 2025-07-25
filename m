From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 02:25:12 +0000
Message-ID: <427615.rc2229989728@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2229989728
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    fixes = ./sed-scripts/${version}-fixes.sed;
> +    post_webfilter = ./sed-scripts/${version}-post_webfilter.sed;
> +  };
> +
> +  ## TODO: make this not ugly?
> +  libmaa = builtins.head (builtins.filter (x: x.pname == "libmaa") pkgs.dict.buildInputs);
> +
> +  gcide = pkgs.callPackage ./gcide.nix { inherit version pkgs; };

`gcide.nix` is a trivial unpack, don't do that. Use `srcs = [ ... ];` for both the debian package source and the dictionary source, and something like `sourceRoot`. See https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#variables-controlling-the-unpack-phase-variables-controlling-the-unpack-phase
