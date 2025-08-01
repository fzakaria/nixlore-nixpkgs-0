From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: move to by-name
Date: Fri, 01 Aug 2025 09:23:41 +0000
Message-ID: <430039.rc2247434687@nixpkgs.nixlore.dev>
In-Reply-To: <430039.patch.88b13f6a4679@nixpkgs.nixlore.dev>
References: <430039@nixpkgs.nixlore.dev> <430039.patch.88b13f6a4679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430039#discussion_r2247434687
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10317,13 +10317,8 @@ with pkgs;
> [...]
> -    (callPackages ../servers/mpd {
> -    })
> -    mpd
> -    mpd-small
> -    mpdWithFeatures
> -    ;
> +  mpd-small = lib.warnOnInstantiate "'mpd-small' is deprecated, please use `mpd.small` instead." mpd.small; # added 2025-08-01
> +  mpdWithFeatures = lib.warnOnInstantiate "'mpdWithFeatures' is deprecated, please use `mpd.withFeatures` instead." mpd.withFeatures; # added 2025-08-01

aren't these supposed to go in aliases.nix?
