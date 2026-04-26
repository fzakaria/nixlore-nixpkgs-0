From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove xcbuild build time dependency, part 2
Date: Sun, 26 Apr 2026 09:07:33 +0000
Message-ID: <513342.rc3143252984@nixpkgs.nixlore.dev>
In-Reply-To: <513342.patch.4649417945b3@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev> <513342.patch.4649417945b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342#discussion_r3143252984
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -40,16 +37,16 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      autoreconfHook
>      makeBinaryWrapper
>      texinfo
> -
> -    # for `PlistBuddy(8)`
> -    xcbuild
> +    re-plistbuddy

Is this a runtime or build time dependency? I'd guess according to the above substitution it is a build time dependency, and hence adding it to `nativeBuildInputs` seems wrong to me.
