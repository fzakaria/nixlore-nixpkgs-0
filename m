From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Wed, 18 Nov 2026 01:05:31 +0000
Message-ID: <589395.c6965807487@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395#issuecomment-6965807487
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have taken your commit to add `update.sh` for OpenTDD and integrated it into this patch set.
> 
> This can probably be dropped. That script was intended for when the assets are in the same expression. You should add this to the sequence instead: `(nix-update-script { })`

I don't think that will work for automatic updates, because we are taking the source straight from the CDN.

It fails with this error:
> nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects right now

However, OpenTTD is **[hosted](https://github.com/OpenTTD/OpenTTD)** at GitHub, so I might just update the `src` to use that instead.
