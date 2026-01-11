From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Sun, 11 Jan 2026 18:34:26 +0000
Message-ID: <477825.rc2680047687@nixpkgs.nixlore.dev>
In-Reply-To: <477825.patch.048084918b37@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.patch.048084918b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2680047687
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
> @@ -113,9 +104,18 @@ stdenv.mkDerivation {
> [...]
> +    ./fix-fiddle.patch
> +  ];
> +
> +  postPatch = ''
> +    # FFmpeg is required to build, and there is a sciprt that fails to find bash
> +    # So we add /bin/sh instead
> +    substituteInPlace Libraries/pd-else/Source/Shared/ffmpeg/build_ffmpeg.sh \
> +        --replace-fail '#!/bin/bash' '#!/bin/sh'

Please use ``patchShebangs`` instead.
