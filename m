From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: set argv to unwrapped binary name
Date: Sun, 04 Jan 2026 21:41:09 +0000
Message-ID: <476929.rc2659946008@nixpkgs.nixlore.dev>
In-Reply-To: <476929.rc2659910107@nixpkgs.nixlore.dev>
References: <476929@nixpkgs.nixlore.dev> <476929.rc2659910107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476929#discussion_r2659946008
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -658,8 +658,8 @@ buildStdenv.mkDerivation {
>        # Remove SDK cruft. FIXME: move to a separate output?
>        rm -rf $out/share/idl $out/include $out/lib/${binaryName}-devel-*
>  
> -      # Needed to find Mozilla runtime
> -      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
> +      # Needed for mesa driconf overrides to have an effect
> +      gappsWrapperArgs+=(--argv0 "$out/bin/${binaryName}")

I'm not sure, and also not sure if this ever was a problem for firefox-[esr] in first place.

I kicked off a build dropping the two lines alltogether and will check once it's finished building.
