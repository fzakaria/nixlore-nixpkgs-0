From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapid-photo-downloader: 0.9.36 -> 0.9.37
Date: Mon, 13 Apr 2026 17:54:39 +0000
Message-ID: <502798.rc3074835625@nixpkgs.nixlore.dev>
In-Reply-To: <502798.rc3072745517@nixpkgs.nixlore.dev>
References: <502798@nixpkgs.nixlore.dev> <502798.rc3072745517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502798#discussion_r3074835625
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
> @@ -100,11 +83,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  # Package has no generally usable unit tests.
> +  # The included doctests expect specific, hardcoded hardware to be present.
> +  # Instead, we just make sure the program runs enough to report its version.
> +  checkPhase = ''
> +    export XDG_DATA_HOME=$(mktemp -d)
> +    export QT_QPA_PLATFORM=offscreen
> +    $out/bin/rapid-photo-downloader --detailed-version
> +  '';

I mindlessly moved some of the code pieces around so the build inputs would be more together. But this is indeed something that can be cleaned up.
