From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Thu, 05 Nov 2026 19:24:54 +0000
Message-ID: <580401.rc4485000442@nixpkgs.nixlore.dev>
In-Reply-To: <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev> <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#discussion_r4485000442
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;
> +
> +  extendDrvArgs =
> +    finalAttrs:
> +    {
> +      passthru ? { },

proton-ge-bin used passthru for these as a theoretical change to one arch shouldn't cause a rebuild for another arch. The trade-off was slim there as passthru.variants was defined statically.

Here we are offering some kind of magic based on a random value in `passthru` that isn't evident just based on the args above.

I'd suggest specifically asking for an argument called `variants` that is also mandatory.
