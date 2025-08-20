From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: remove `coreaudio_sound.cpp` patch (upstreamed)
Date: Wed, 20 Aug 2025 14:23:13 +0000
Message-ID: <435273.rc2288353142@nixpkgs.nixlore.dev>
In-Reply-To: <435273.patch.05a87535497e@nixpkgs.nixlore.dev>
References: <435273@nixpkgs.nixlore.dev> <435273.patch.05a87535497e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435273#discussion_r2288353142
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -117,16 +117,6 @@ stdenv.mkDerivation rec {
> [...]
>      ./001-use-absolute-paths.diff
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    # coreaudio_sound.cpp compares __MAC_OS_X_VERSION_MIN_REQUIRED to 1200
> -    # instead of 120000, causing it to try to use a constant that isn't
> -    # actually defined yet when targeting macOS 11 like Nixpkgs does.
> -    # Backport mamedev/mame#13890 until the next time we update MAME.
> -    (fetchpatch {

Can you remove `fetchpatch` from inputs?
