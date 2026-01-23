From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 9.0.0
Date: Fri, 23 Jan 2026 13:05:50 +0000
Message-ID: <482805.rc2721122806@nixpkgs.nixlore.dev>
In-Reply-To: <482805.rc2719083313@nixpkgs.nixlore.dev>
References: <482805@nixpkgs.nixlore.dev> <482805.rc2719083313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482805#discussion_r2721122806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
> @@ -27,24 +28,30 @@ stdenv.mkDerivation rec {
> [...]
>      gsettings-desktop-schemas
>      gtk3
>    ];
>  
> +  unpackPhase = ''
> +    unzip $src -d source
> +    cd source
> +  '';

> But this suggestion doesn't really make sense, as $curSrc is not defined. This is probably a typo should be $src.

Oh, yeah, that can be.

> I wan't to add a commit that implements the necessary changes. What should the commit message be? And do I have to squash the commits? If possible I'd like to do that on github, because I don't want to download the whole nixpkgs.

Yep, squashing is correct.

Nope, the GitHub web ui doesn't allow that. You can try shallow cloning the repo, but you cannot really get around having at least a shallow clone where you can test things.

> Also is there a reason why you used unpackCmd instead of unpackPhase?

unpackCmd should be read in the default unpackPhase and we do not need to add runHook for the pre and post phase.
