From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:50:15 +0000
Message-ID: <499915.rc2935811147@nixpkgs.nixlore.dev>
In-Reply-To: <499915.rc2935804787@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.rc2935804787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935811147
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-unwrapped/darwin.nix b/pkgs/by-name/st/steam-unwrapped/darwin.nix
> @@ -0,0 +1,93 @@
> [...]
> +    runHook preInstallCheck
> +
> +    test -d "$out/Applications/Steam.app"
> +    test -x "$out/bin/steam"
> +    test -f "$out/Applications/Steam.app/Contents/MacOS/steam_osx"
> +
> +    ${file}/bin/file "$out/Applications/Steam.app/Contents/MacOS/steam_osx" | grep -F "arm64"
> +

Changed the Darwin install check to assert that `file` reports a Mach-O binary and that the current host architecture is present, instead of hard-coding `arm64`. The package still builds on `aarch64-darwin`, and the realized app bundle remains codesign-valid after the change.
