From: "bdura" <bdura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: add darwin support
Date: Tue, 20 Oct 2026 21:59:36 +0000
Message-ID: <576533.rc4330790706@nixpkgs.nixlore.dev>
In-Reply-To: <576533.rc4330012790@nixpkgs.nixlore.dev>
References: <576533@nixpkgs.nixlore.dev> <576533.rc4330012790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576533#discussion_r4330790706
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/darwin.nix b/pkgs/by-name/or/orca-slicer/darwin.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  inherit pname version;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v${finalAttrs.version}/OrcaSlicer_Mac_universal_V${finalAttrs.version}.dmg";

My understanding was that shipping binaries was the only viable route for macos GUI apps, because of the inability to sign/notarize the bundle with a developer ID when building from source.

I'll look into building it from source and see if the app is usable that way. It might take a bit a time though!
