From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Sat, 09 Aug 2025 13:09:38 +0000
Message-ID: <428670.rc2264702412@nixpkgs.nixlore.dev>
In-Reply-To: <428670.r3102950335@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.r3102950335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2264702412
X-GitHub-Login: SigmaSquadron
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

```suggestion
        if stdenv.hostPlatform == "x86_64-linux" then
          "lib64"
        else if stdenv.hostPlatform == "i686_linux" then
```
For cross-compilation reasons, use `hostPlatform` to figure out the platform we're trying to build this package for.
