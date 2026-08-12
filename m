From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Wed, 12 Aug 2026 19:06:59 +0000
Message-ID: <551961.rc3769512630@nixpkgs.nixlore.dev>
In-Reply-To: <551961.patch.81a876d81856@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev> <551961.patch.81a876d81856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#discussion_r3769512630
X-GitHub-Login: 06kellyjac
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

is it an actual out-of-bounds error produced by GCC's optimizations?

Usually an out-of-bounds read would be considered a CVE
https://nvd.nist.gov/vuln/detail/CVE-2023-52169

I'd rather turn off an optimization or wait for gcc 16 to fix the bug than introduce an actual out-of-bounds read.
