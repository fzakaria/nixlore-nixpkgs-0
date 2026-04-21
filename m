From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tor,mullvad}-browser: 15.0.9 -> 15.0.10, add maintainer
Date: Tue, 21 Apr 2026 14:52:12 +0000
Message-ID: <512076.rc3118318313@nixpkgs.nixlore.dev>
In-Reply-To: <512076.rc3118286572@nixpkgs.nixlore.dev>
References: <512076@nixpkgs.nixlore.dev> <512076.rc3118286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512076#discussion_r3118318313
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
> @@ -291,7 +291,7 @@ stdenv.mkDerivation rec {
>      inherit sources;
>      updateScript = callPackage ./update.nix {
>        inherit pname version meta;
> -      baseUrl = "https://cdn.mullvad.net/browser/";
> +      baseUrl = "https://dist.torproject.org/mullvadbrowser/";

Usually, the folks on the applications team publish to dist.torproject.org first. When I was testing this build last night, dist.tpo had the update by 23:00 UTC while the Mullvad CDN didn't have it until well after 06:00 UTC this morning (unsure of exact time). This has been consistently the case over the last few releases. This is thus just a little more convenient to test more quickly.
