From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:41:25 +0000
Message-ID: <444603.rc2365634607@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365634607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      src = fetchFromGitLab {
> +        domain = "gitlab.linphone.org";
> +        owner = "public";
> +        group = "BC";
> +        repo = "linphone-sdk";
> +        rev = linphoneVersion;
> +        hash = linphone-sdk-hash;
> +        fetchSubmodules = true;

I've personally seen `fetchSubmodules` create hash non-determinism. The alternative is to write out in Nix the modules to be fetched, then link them up in a `postFetch` in this derivation.
