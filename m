From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onetbb: fix build on exotic platforms
Date: Sun, 14 Sep 2025 21:00:38 +0000
Message-ID: <442996.rc2347575605@nixpkgs.nixlore.dev>
In-Reply-To: <442996.r3222446594@nixpkgs.nixlore.dev>
References: <442996@nixpkgs.nixlore.dev> <442996.r3222446594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442996#discussion_r2347575605
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbb_2022/package.nix b/pkgs/by-name/tb/tbb_2022/package.nix
> @@ -36,6 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
>      #
>      # <https://github.com/uxlfoundation/oneTBB/pull/1849>
>      ./fix-libtbbmalloc-dlopen.patch
> +
> +    # Only enable fcf-protection on x86 based processors
> +    # <https://github.com/uxlfoundation/oneTBB/pull/1768>
> +    (fetchpatch2 {

`fetchpatch2` is a foot‐gun and I don’t think we should use it unless we have to (such as for renames); it’s just going to add more pain to the migration to a `fetchpatch3` now that upstream is fixing the issues we ran into with it. I realize we started recommending it in the docs though, seemingly without knowledge of its reproducibility issues, and that has already caused an unfortunate proliferation of it, so not a blocker.
