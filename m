From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 23:49:21 +0000
Message-ID: <428670.rc2274887681@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264702732@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264702732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274887681
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  preConfigure = ''
> +    chmod u+x configure
> +  '';
> +
> +  installPhase =
> +    let
> +      filterdir = "$out/cups/lib/filter";
> +      docdir = "$out/share/doc";

> Just so I understand: When I look at the PKGBUILD from the AUR package, the package name is part of the path to the documentation, since ${pkgname} is part of the path. When I look at the .spec file of the rpm package, the package name is part of the path to the documentation, although it is more difficult to recognize with %{buildroot}%{_docdir}, but %{buildroot} should in turn contain %{pkgtarname}-%{version}-%{release} as part of it. Is that correct?

I don't actually know; I'm not familiar with the specifics of RPM and PKGBUILD packaging.

> With NixOS, by using $out, which already includes epson-inkjet-printer-workforce-840-series as part of the path in the store, is it still possible to have a conflict with documentation files of the same name from other packages? I'm just curious and eager to learn.

Not inside the store, thankfully; the hashed store paths prevent any conflicts. The issue happens when merging paths into a NixOS environment. The store paths are then stripped, and everything is combined inside a given directory so it can be used in the actual system. (usually `/run/current-system`)
