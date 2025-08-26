From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vdirsyncer: fix test
Date: Tue, 26 Aug 2025 14:45:53 +0000
Message-ID: <437045.rc2301244398@nixpkgs.nixlore.dev>
In-Reply-To: <437045.patch.d7c3923fcf26@nixpkgs.nixlore.dev>
References: <437045@nixpkgs.nixlore.dev> <437045.patch.d7c3923fcf26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437045#discussion_r2301244398
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -38,6 +39,14 @@ buildPythonPackage rec {
>      hash = "sha256-5DeFH+uYXew1RGVPj5z23RCbCwP34ZlWCGYDCS/+so8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # fix event_loop missing
> +      url = "https://github.com/pimutils/vdirsyncer/commit/164559ad7a95ed795ce4ae8d9b287bd27704742d.patch";

Would prefer something like `url = https://github.com/pimutils/vdirsyncer/pull/1185.patch` to be more self-documenting. `hash` should stay the same I think.
