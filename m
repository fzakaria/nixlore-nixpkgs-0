From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: fix build with libinput 1.31
Date: Thu, 07 May 2026 16:40:47 +0000
Message-ID: <517752.rc3203128928@nixpkgs.nixlore.dev>
In-Reply-To: <517752.patch.cc771b738b3b@nixpkgs.nixlore.dev>
References: <517752@nixpkgs.nixlore.dev> <517752.patch.cc771b738b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517752#discussion_r3203128928
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
> @@ -84,6 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/ValveSoftware/gamescope/commit/4ce1a91fb219f570b0871071a2ec8ac97d90c0bc.diff";
>        hash = "sha256-O358ScIIndfkc1S0A8g2jKvFWoCzcXB/g6lRJamqOI4=";
>      })
> +
> +    # Backport upstream patch for wlroots fixing build with libinput 1.31
> +    (fetchpatch {
> +      url = "https://github.com/misyltoad/wlroots/compare/54e844748029d4874e14d0c086d50092c04c8899...c08d99437ec8bb56a703f04ad1ef199502c62d10.diff";

For more context:

 - https://github.com/misyltoad/wlroots/compare/54e844748029d4874e14d0c086d50092c04c8899...c08d99437ec8bb56a703f04ad1ef199502c62d10
 - https://github.com/misyltoad/wlroots/compare/c1d38536c926134698ff2615843e0d4103e84ac4...misyltoad:wlroots:gamescope

Where:

 - `c1d38536c926134698ff2615843e0d4103e84ac4` is [tag `0.20.0`](https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.20.0)
 - the `gamescope` branch tip is `c08d99437ec8bb56a703f04ad1ef199502c62d10`
