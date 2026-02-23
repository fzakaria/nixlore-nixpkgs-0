From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: 4.1.0 -> 4.1.1
Date: Mon, 23 Feb 2026 19:51:46 +0000
Message-ID: <492458.rc2842772211@nixpkgs.nixlore.dev>
In-Reply-To: <492458.patch.1bafdab7d466@nixpkgs.nixlore.dev>
References: <492458@nixpkgs.nixlore.dev> <492458.patch.1bafdab7d466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492458#discussion_r2842772211
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -99,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
>      pushd third-party
>      for f in *; do
> -        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl ]]; then
> +        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then

I am wondering about this; they've vendored in some C using https://github.com/madler/crcany and generally we'd prefer for them to use versions packaged / provided by nixpkgs. But that code is auto generated (and they also edited the header), which I guess means it's not the kind of thing we can just package and provide?
