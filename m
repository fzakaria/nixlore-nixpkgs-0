From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 19:47:13 +0000
Message-ID: <523139.rc3295210162@nixpkgs.nixlore.dev>
In-Reply-To: <523139.r4353300216@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.r4353300216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295210162
X-GitHub-Login: emilazy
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

That surprises me. Perhaps more likely to be the Nix partially‐present outputs leading to codesigning errors bug?
