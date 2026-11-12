From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:17:04 +0000
Message-ID: <586342.rc4547457571@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542391850@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542391850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547457571
X-GitHub-Login: abkein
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

No, it comes from the same PR https://github.com/veusz/veusz/pull/830. I made it explicit.
