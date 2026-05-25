From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 02:26:36 +0000
Message-ID: <523139.rc3295794838@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3295210162@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3295210162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295794838
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
> @@ -122,6 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # be honest with you.
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-fno-assume-unique-vtables";
>  
> +  # The installed thrift1 is killed immediately on Darwin after strip.
> +  dontStrip = stdenv.hostPlatform.isDarwin;

Nevermind. I don't know how it worked without it during my testing but I just tried running `nixpkgs-review` on this PR without any local builds cached and sure enough it gets immediately killed on startup.

Added it back for now. Could you expand on what "partially-present" output means?
