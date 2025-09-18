From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Thu, 18 Sep 2025 07:51:34 +0000
Message-ID: <443726.rc2357912306@nixpkgs.nixlore.dev>
In-Reply-To: <443726.rc2357471073@nixpkgs.nixlore.dev>
References: <443726@nixpkgs.nixlore.dev> <443726.rc2357471073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443726#discussion_r2357912306
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -140,11 +151,11 @@ switch arg [
> [...]
> -        rv = release.${v} // {
> -          inherit sha256;
> -        };
> +        givenHash = release.${v}.hash or "";
> +        hash = if givenHash == "" then fakeHash else givenHash;
> +        givenSha256 = release.${v}.sha256 or "";
> +        sha256 = if givenSha256 == "" then fakeSha256 else givenSha256;
> +        rv = release.${v} // (if release.${v} ? hash then { inherit hash; } else { inherit sha256; });

> I don’t understand the logic here. It seems that { hash = fakeHash; } is never used and { sha256 = fakesha256; } is preferred.

I was trying to follow the old assignment style here, if no `hash` is provided to a release, the value of `hash` will be set to `fakeHash`. If provided, `hash` will stay the same. Same goes for `sha256`. If `hash` attribute is present in the release, pass the actual `hash` (be it fake hash or the original value) to fetcher defined above, else default to old sha256 behavior.

If you don't mind changing the style here, your snippet is obviously more readable.
