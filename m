From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.13.0 -> 8.14.0
Date: Sun, 14 Jun 2026 12:48:11 +0000
Message-ID: <531481.rc3409555115@nixpkgs.nixlore.dev>
In-Reply-To: <531481.rc3409240567@nixpkgs.nixlore.dev>
References: <531481@nixpkgs.nixlore.dev> <531481.rc3409240567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531481#discussion_r3409555115
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -97,6 +97,32 @@ stdenv.mkDerivation (finalAttrs: {
>        revert = true;
>        hash = "sha256-WZsN2qm6lX121bDf7SoN75flXtCTmPPpwtHK0ayjkPc=";
>      })
> +
> +    # https://github.com/NixOS/nixpkgs/blob/8e689a91c5b4e47b57dee488dd7e319cc704eb9d/pkgs/applications/networking/browsers/chromium/common.nix#L620-L623
> +    # clang++: error: unknown argument: '-fno-lifetime-dse'
> +    ./chromium-147-llvm-22.patch

The Electron bump to version 42, which now uses Chromium 148, requires some additional patches to run on Darwin.
