From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 19:06:33 +0000
Message-ID: <549179.rc3715423608@nixpkgs.nixlore.dev>
In-Reply-To: <549179.patch.44cfb2b9d20b@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.patch.44cfb2b9d20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715423608
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr2/package.nix b/pkgs/by-name/ep/epson-escpr2/package.nix
> @@ -27,10 +27,8 @@ stdenv.mkDerivation {
>    patches = [
>      # Fixes "implicit declaration of function" errors
>      # source of patch: https://aur.archlinux.org/packages/epson-inkjet-printer-escpr2
> -    (fetchurl {
> -      url = "https://aur.archlinux.org/cgit/aur.git/plain/bug_x86_64.patch?h=epson-inkjet-printer-escpr2&id=8fbca325d6d39fa3ffe001f90a432380bdeacc2f";

Once again, these are pinned down to a hash, and (imo) are even less likely to be updated than package `src`s.

Meanwhile, vendoring them here results in adding 5k lines of code, which bloats the `nixpkgs` tarball.

- cc #327064
