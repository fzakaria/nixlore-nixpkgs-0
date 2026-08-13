From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Thu, 13 Aug 2026 16:19:05 +0000
Message-ID: <551961.rc3777113068@nixpkgs.nixlore.dev>
In-Reply-To: <551961.rc3769512630@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev> <551961.rc3769512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#discussion_r3777113068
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

Thanks for digging into this :slightly_smiling_face:

Maybe we need to keep our eyes peeled for a new issue or report one?

Worst case I don't think `-fno-inline` would introduce bugs/vulns, just run a bit slower? :thinking:
