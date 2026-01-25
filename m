From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Sun, 25 Jan 2026 03:54:13 +0000
Message-ID: <476301.rc2724841629@nixpkgs.nixlore.dev>
In-Reply-To: <476301.rc2658074252@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.rc2658074252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2724841629
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -91,7 +91,18 @@ lib.init bootStages
>        inherit config;
>        overlays = overlays ++ crossOverlays;
>        selfBuild = false;
> -      inherit stdenvNoCC;
> +      # we don't want this in stdenv
> +      stdenvNoCC = stdenvNoCC.override (old: {

I had another look at this and I didn't come up with any great ideas to improve it without a bunch of unclear work.

The new block is for 'things needed in stdenvNoCC, but not stdenv'.  Assuming we need that, it seems like a reasonable way to do it.

If it was safe to add to all stdenvs, we could do something similar to this above:

```
            ++ lib.optionals (hostPlatform.isLinux && !buildPlatform.isLinux) [ buildPackages.patchelf ]
```

However, we're adding a wrapped bintools with `libc = null` (in order to break the cycle on libc), and adding it to all stdenvs seems likely to cause a conflict with `stdenv.cc.bintools`.

One thing I could try is adding a hook above (like patchelf) that sets a new environment variable (not $OBJDUMP)  to `${binutils-unwrapped}/bin/objdump`, and use that in the script.  Do you think that would be better?
