From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:32:13 +0000
Message-ID: <586342.rc4542391850@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542391850
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -33,33 +43,44 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -  # vectorfield.vsz renders a PPM bitmap whose pixel values differ across Qt versions/platforms
> -  patches = [ ./skip-vectorfield-test.patch ];
> +  patches = [
> +    # vectorfield.vsz renders a PPM bitmap whose pixel values differ across Qt versions/platforms
> +    ./skip-vectorfield-test.patch
> +    # https://github.com/veusz/veusz/pull/830
> +    ./sip-pyproject.patch
> +    ./use-pyvo-samp.patch

Perhaps you forgot to comment url to the pr for this one?
