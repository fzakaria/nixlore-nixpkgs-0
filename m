From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: set argv to unwrapped binary name
Date: Mon, 05 Jan 2026 10:04:34 +0000
Message-ID: <476929.rc2660949837@nixpkgs.nixlore.dev>
In-Reply-To: <476929.rc2659910107@nixpkgs.nixlore.dev>
References: <476929@nixpkgs.nixlore.dev> <476929.rc2659910107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476929#discussion_r2660949837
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

This is indeed equivalent. I dropped line and comment entirely, and updated the commit message. Also tested with `firefox-esr`.
