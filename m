From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gather_v1/v2: initi gather [darwin-only]
Date: Wed, 25 Mar 2026 08:24:36 +0000
Message-ID: <503285.rc2986564500@nixpkgs.nixlore.dev>
In-Reply-To: <503285.patch.121552182c49@nixpkgs.nixlore.dev>
References: <503285@nixpkgs.nixlore.dev> <503285.patch.121552182c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503285#discussion_r2986564500
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatherv2/package.nix b/pkgs/by-name/ga/gatherv2/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    7zz x -sns- "$src"
> +    runHook postUnpack
> +  '';

The HFS DMG extracts into a version-stamped wrapper directory _(e.g. "GatherV2 0.39.1-universal/GatherV2.app")_, so sourceRoot cannot point directly at the .app - it is located via glob in installPhase.

`-sns-` suppresses HFS alternate data streams (xattr forks) that 7zz would otherwise extract as extra files, which invalidates the upstream codesign seal and causes macOS Gatekeeper to reject the app. I tested this extensively on both intel&darwin machines.
