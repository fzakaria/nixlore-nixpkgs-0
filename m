From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libzdb: 3.4.1 -> 3.5.0, adopt; opendkim: mark insecure, adopt
Date: Mon, 16 Feb 2026 21:25:23 +0000
Message-ID: <489486.rc2814084762@nixpkgs.nixlore.dev>
In-Reply-To: <489486.rc2812830849@nixpkgs.nixlore.dev>
References: <489486@nixpkgs.nixlore.dev> <489486.rc2812830849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489486#discussion_r2814084762
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -49,11 +50,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = [ ];
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.unix;
> +    mainProgram = "opendkim";
> +    knownVulnerabilities = [
> +      "CVE-2020-35766: Privilege escalation in test suite"
> +      "CVE-2022-48521: Specially crafted e-mails can bypass DKIM signature validation"
> +      "Upstream OpenDKIM hasn't been updated in years, and is assumed to be unmaintained."

I'm not sure we should, since it still seems relatively popular and a lot of places recommend using it (search for `postfix dkim` and you'll find plenty of blogs/posts/etc, it's pretty much the default). I think it'd be best to leave it in with the insecure warning for the foreseeable future.
