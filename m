From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: 1.4.0 -> 1.4.1
Date: Wed, 02 Sep 2026 21:22:46 +0000
Message-ID: <559275.rc3918802524@nixpkgs.nixlore.dev>
In-Reply-To: <559275.rc3918491436@nixpkgs.nixlore.dev>
References: <559275@nixpkgs.nixlore.dev> <559275.rc3918491436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559275#discussion_r3918802524
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -95,6 +96,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        substituteInPlace scripts/create_bundle.sh \
>          --replace-fail target/mac/ $out/Applications/ \
>          --replace-fail /bin/echo ${coreutils}/bin/echo
> +      patchShebangs scripts/create_bundle.sh

great q! I did this because it's what is in the espanso/espanso repo's [nix package builder](https://github.com/espanso/espanso/blob/v2.4.1/nix/espanso.nix). I did not know it had been removed from this package (didn't think to look this was my first experience with espanso).

I see in https://github.com/NixOS/nixpkgs/pull/443247#pullrequestreview-3332037151 you recommended removing them. I'll do so, was going to test on aarch64-darwin next but I'll test on it without these lines as it was previously removed.

Update incoming.

--edit--

Updated.
