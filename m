From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 12:40:02 +0000
Message-ID: <543550.rc3614322771@nixpkgs.nixlore.dev>
In-Reply-To: <543550.rc3613868132@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.rc3613868132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3614322771
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/mpd.nix b/pkgs/applications/audio/mopidy/mpd.nix
> @@ -7,16 +7,19 @@
> [...]
> +  version = "4.0.0";
>    pyproject = true;
>  
>    src = fetchPypi {
>      inherit (finalAttrs) version;
> -    pname = "Mopidy-MPD";
> -    hash = "sha256-CeLMRqj9cwBvQrOx7XHVV8MjDjwOosONVlsN2o+vTVM=";
> +    pname = "mopidy_mpd";

`fetchPypi.pname` selects the published artifact name here, not the project display name. PyPI's 4.0.0 sdist is `mopidy_mpd-4.0.0.tar.gz`; the derivation resolves to `mirror://pypi/m/mopidy_mpd/mopidy_mpd-4.0.0.tar.gz`. The underscore is therefore required for this release.
