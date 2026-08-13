From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Thu, 13 Aug 2026 18:18:39 +0000
Message-ID: <550774.rc3777994965@nixpkgs.nixlore.dev>
In-Reply-To: <550774.rc3770432991@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.rc3770432991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3777994965
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PrimeIntellect-ai";
> +    repo = "prime-agent";
> +    rev = "95afd319a78ae017a41241d50b013d656a0685ce";
> +    hash = "sha256-0QheD6herrWiLxEugmQytSJ0yd48SY+k7uDHiS88AoA=";
> +    # The upstream lockfile omits registry metadata for workspace dependencies.
> +    postFetch = ''
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin "export REQUESTS_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"}

Are we wanting to wait for this PR to go in before this one? Or is this more of an FYI?
