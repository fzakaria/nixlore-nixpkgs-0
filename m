From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Sun, 13 Sep 2026 16:55:22 +0000
Message-ID: <551961.rc4000216127@nixpkgs.nixlore.dev>
In-Reply-To: <551961.rc3769512630@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev> <551961.rc3769512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#discussion_r4000216127
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -71,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    env.NIX_CFLAGS_COMPILE = toString (
> -    lib.optionals stdenv.hostPlatform.isDarwin [
> +    [
> +      # GCC 16 fails due to what is ostensibly an out-of-bounds read, but it is
> +      # introduced by GCC's own optimizations; building with -O0 or -fno-inline
> +      # does not trigger a failure. Possibly related GCC bug:
> +      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
> +      "-Wno-error=array-bounds"

it looks like i completely missed this earlier while looking through distros and issues. apparently debian has decided that this is a non-issue, and has gone through effectively the same approach we're doing here: https://salsa.debian.org/debian/7zip/-/blob/master/debian/patches/0008-Use-Wno-error-array-bounds-option-to-some-specific-f.patch?ref_type=heads (though even more targeted to specific files). it was already reported upstream at https://sourceforge.net/p/sevenzip/bugs/2604/ and https://github.com/ip7z/7zip/issues/214. i don't know how i missed these earlier :sweat_smile:
