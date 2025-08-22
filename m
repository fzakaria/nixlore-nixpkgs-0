From: "neil-lobo" <neil-lobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Fri, 22 Aug 2025 03:20:16 +0000
Message-ID: <435434.c3212895557@nixpkgs.nixlore.dev>
In-Reply-To: <435434@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#issuecomment-3212895557
X-GitHub-Login: neil-lobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and maybe display a distribution provided text instead. (e.g. "nixpkgs build")

I don't really like this solution. It wouldn't make sense for custom derivations that use `buildChatterino` that don't live in nixpkgs, I'd rather make it agnostic.

Before doing some research, I figured that the only path forward was to modify `fetchFromGitHub` (or `fetchgit`, or make a new fetcher) to populate `rev` with the commit hash when `tag` is present, before the `.git/` folder is deleted. However, I came across [this comment](https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1846499599) that uses `postFetch`, something I didn't know was available. With this, we can do what we need while `.git/` is still present, then delete it entirely. I'm still pretty new to nix in general but I believe this addresses your concern.

I've updated this PR with those changes, let me know what you think!
