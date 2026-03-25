From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 20:23:41 +0000
Message-ID: <503470.rc2990839130@nixpkgs.nixlore.dev>
In-Reply-To: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2990839130
X-GitHub-Login: SigmaSquadron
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

We could perhaps package the font and extension individually.
