From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:48 +0000
Message-ID: <428670.rc2274425669@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264702412@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264702412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274425669
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    let
> +      filterdir = "$out/cups/lib/filter";
> +      docdir = "$out/share/doc";
> +      ppddir = "$out/share/cups/model/${pname}";
> +      libdir =
> +        if stdenv.system == "x86_64-linux" then
> +          "lib64"
> +        else if stdenv.system == "i686_linux" then

Good to know, and thanks for the tip.

When I look at `stdenv.hostPlatform` using `nix repl`, there are several possibilities: In addition to `stdenv.hostPlatfom.system` with a string as its value, i.e. `“x86_64-linux”` or `“i868_linux”`, which is checked for equality, there is also `stdenv.hostPlatform.{isx86_64,isi686}` with a boolean value of `true/false`.

Is it a matter of preference which one you use, or is one usually preferred over the other?
