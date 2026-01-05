From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefer-remote-fetch: Fix evaluation for all fetchers and export additional attributes
Date: Mon, 05 Jan 2026 15:04:41 +0000
Message-ID: <475142.rc2661813545@nixpkgs.nixlore.dev>
In-Reply-To: <475142.patch.96ed29f4b734@nixpkgs.nixlore.dev>
References: <475142@nixpkgs.nixlore.dev> <475142.patch.96ed29f4b734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475142#discussion_r2661813545
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
> @@ -10,24 +10,38 @@
> [...]
> +{
> +  binary-cache = preferLocal super.binary-cache;
> +  buildenv = preferLocal super.buildenv;
> +  fetchfossil = preferLocal super.fetchfossil;
> +  fetchdocker = preferLocal super.fetchdocker;
> +  fetchgit = (preferLocal super.fetchgit) // {
> +    inherit (super.fetchgit) getRevWithTag;
> +  };

This looks fishy to me: I think it's adding the name into the `__functor` attrset. If it works for you, I think it's fine though.
