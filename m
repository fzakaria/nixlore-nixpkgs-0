From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrtg: fix build with gcc15
Date: Wed, 06 May 2026 20:41:42 +0000
Message-ID: <516338.rc3197368210@nixpkgs.nixlore.dev>
In-Reply-To: <516338.patch.752ea94f23a3@nixpkgs.nixlore.dev>
References: <516338@nixpkgs.nixlore.dev> <516338.patch.752ea94f23a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516338#discussion_r3197368210
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrtg/package.nix b/pkgs/by-name/mr/mrtg/package.nix
> @@ -38,10 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # gcc14 broke detection of printf format specifiers
>      # building from master seems to be fixed upstream, so next release can (likely) drop the patch
> -    # just keep the CFLAGS below
>      ./configure-long-long-format-gcc14.patch
> +    # fix gcc15 build, remove after next release
> +    (fetchpatch {
> +      name = "fix-gcc15.patch";
> +      url = "https://github.com/oetiker/mrtg/commit/a64a83210643114b3a892e70ce07ded5bd5de054.patch";

👍
