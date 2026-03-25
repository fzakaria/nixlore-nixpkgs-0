From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:25:13 +0000
Message-ID: <503470.rc2991422030@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2990839130@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2990839130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991422030
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  (_: {
> +    preFixup = ''
> +      # copy fonts from the binary package
> +      rm -rf $out/lib/mullvad-browser/fonts
> +      cp -r ${mullvadbrowser-assets}/Browser/fonts $out/lib/mullvad-browser/
> +
> +      # copy extensions from the binary package
> +      cp -r ${mullvadbrowser-assets}/Browser/distribution $out/lib/mullvad-browser/

I don't quite get why you would want that.
To explain a bit: the fonts are [cumbersome](https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/tree/main/projects/fonts?ref_type=heads) to retrieve from their original sources, and for reproducibility, taking them from the binaries is a good idea imo.
And the add-ons are in my understanding part of the mullvad-browser package, and having tor browser discussions in mind, I'm quite certain they are and should be signed by Mozilla, hence we cannot build/package them we want, we have to take a signed copy (and the binary release is available anyways, so I took it from there, again matching the version they bundle).
