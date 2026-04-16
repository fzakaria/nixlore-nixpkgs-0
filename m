From: "remilia-dev" <remilia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 3.12.0 -> 3.16.0
Date: Thu, 16 Apr 2026 05:36:43 +0000
Message-ID: <509274.rc3090974311@nixpkgs.nixlore.dev>
In-Reply-To: <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
References: <509274@nixpkgs.nixlore.dev> <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509274#discussion_r3090974311
X-GitHub-Login: remilia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix

In my setup, I've updated Mealie locally to `3.15.2` using these changes + changes to version/hashes.

I wanted to note that I also ended up having to change this line to `yarn --offline generate`. It seems the `--env production` causes the output to be in `production/.output/public` (rather than `.output/public` as installPhase expects) *and the UI behaved oddly*. Sometimes Nuxt's standard dev page would load rather than Mealie; especially when hard refreshing. Not using `--env production` fixed that issue & I believe matches Mealie's [current build process](https://github.com/mealie-recipes/mealie/blob/a7a08b6b11345e2f921bce0936e97fa3b299dc45/.github/workflows/build-package.yml#L48).
