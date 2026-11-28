From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Sat, 28 Nov 2026 19:49:05 +0000
Message-ID: <593521.rc4728559002@nixpkgs.nixlore.dev>
In-Reply-To: <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4728559002
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -1,100 +1,81 @@
> [...]
> -        url = "https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
> -        stripRoot = false;
> -        inherit hash;
> +    stdenvNoCC.mkDerivation (finalAttrs: {
> +      inherit pname;
> +      version = "2.60";
> +      src = fetchurl {
> +        # Launchpad is used to provide a more reliable download than internet archive.

Not blocking: I think "a more reliable download than internet archive" is confusing. Someone reading this, without having knowledge of the history of this package, would have no idea why the Internet Archive is even relevant.

I'd suggest something like this:

> The font author no longer makes these fonts readily available from their website. Instead, obtain a copy archived on Launchpad from when the fonts were available with a free license.
