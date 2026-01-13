From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Tue, 13 Jan 2026 13:18:18 +0000
Message-ID: <476301.rc2686400553@nixpkgs.nixlore.dev>
In-Reply-To: <476301.rc2658074252@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.rc2658074252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2686400553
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

`{bintools,cc}-wrapper` are the places that I know for sure output .exe links from `stdenvNoCC`, so they need to have the correct dll links in place.

long-term I think we could use something simpler than objdump for this:

```
  "$OBJDUMP" -p "$1" \
    | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
    | sort -u
```

however, that will take some work to replace.
