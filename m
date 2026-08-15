From: "crumblingMizzle" <crumblingMizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sat, 15 Aug 2026 19:05:51 +0000
Message-ID: <544392.rc3790050180@nixpkgs.nixlore.dev>
In-Reply-To: <544392.rc3790005457@nixpkgs.nixlore.dev>
References: <544392@nixpkgs.nixlore.dev> <544392.rc3790005457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544392#discussion_r3790050180
X-GitHub-Login: crumblingMizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -20,13 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  env.PCRE2_CONFIG = "${pcre2.dev}/bin/pcre2-config";
>    strictDeps = true;
>    nativeBuildInputs = [
>      autoconf
>      automake
>      libtool
>      bison
> -    pcre2

Good question, hadn't thought to try that!  Gave them each a quick test and unfortunately both fail to build with the same error as plain `pcre2`
Edit: didn't see Hythera's comment before testing haha :slightly_smiling_face:
