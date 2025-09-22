From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:11:02 +0000
Message-ID: <444470.rc2369712206@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369712206
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -43,6 +44,26 @@ lib.makeScope newScope (
> [...]
> +    cygwin = callPackage ./cygwin {
> +      stdenv = stdenvNoLibc;
> +    };
> +
> +    # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
> +    cygwin-nobin = cygwin // {
> +      bin = emptyDirectory;
> +    };

It may be worth making a seperate cygwin pkgset, or make a sub pkgset so it's clear these are for Cygwin. These names make it very unclear what they are. If I see `w32api1, I would think "this is the win32 API headers", which they might be, I'm not sure, but they are specifically for Cygwin according to the mingwW64 config script.

Then either:
1. Make new derivations that inherit the source of mingwW64
or
2. Use override + overrideAttrs to set the config correctly.

But one thing it needs to do is set the meta.description so it's clear what it's for. 

My preference would be for the former
