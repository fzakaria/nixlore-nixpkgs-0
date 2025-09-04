From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Thu, 04 Sep 2025 08:38:40 +0000
Message-ID: <439982.rc2321289773@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.e82cbb2c28cc@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.e82cbb2c28cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2321289773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
> @@ -61,7 +61,7 @@ stdenv.mkDerivation {
>      # Used to be GPLv2.  The license distributed with the fonts looks
>      # more like a modified BSD, but still contains the GPLv2 embedded
>      # font exception, and some not-for-resale language.
> -    license = "unknown";
> +    license = lib.licenses.nafees;

While I can absolutely get behind turning licenses into attrsets instead of bare strings, I'm not sure whether moving licenses that are used a single time for a specific package into licenses.nix is the right move.

For example in this case, there is a lengthy comment about the license. I think it would make a lot more sense to inline the attrset here.

The same probably applies to all other licenses that are used a single time only.
