From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: provide ISO file sources as passthru
Date: Fri, 29 May 2026 17:25:42 +0000
Message-ID: <525481.rc3325922372@nixpkgs.nixlore.dev>
In-Reply-To: <525481.rc3323479676@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev> <525481.rc3323479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481#discussion_r3325922372
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -43,15 +43,21 @@ let
>      # fat binary
>      aarch64-darwin = x86_64-darwin;
>    };
> +  # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
> +  # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99). The first ISO contains the base game.
> +  iso1 = fetchurl {

You're both misunderstanding, my intent is to keep everything in the patch *almost* the same, it's just fixing the semantics a little to get rid of a `let` binding that cannot be interacted with downstream instead of adding more un-interactable indirection.

Or, more succinctly, `stdenv.mkDerivation` *has* an `unpackPhase`, why are we unpacking the ISOs before that phase?

In practice, I'm proposing something like this:

```nix
stdenv.mkDerivation {
  srcs = [
    (srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}"))
    (fetchurl {
      url = "https://archive.org/download/ut-goty/UT_GOTY_CD1.iso";
      hash = "sha256-4YSYTKiPABxd3VIDXXbNZOJm4mx0l1Fhte1yNmx0cE8=";
    })
    (fetchurl {
      url = "https://archive.org/download/ut-goty/UT_GOTY_CD2.iso";
      hash = "sha256-2V2O4c+VVi7gI/1UA17IgT1CdfY9GEdCMiCYbtyNANg=";
    })
  ];

  unpackPhase = ''
    runHook preUnpack

    tar xf "$srcs/OldUnreal-UTPatch-something-Linux-something.tar.bz2"
    bsdtar -xvf "$srcs/UT_GOTY_CD1.iso"
    bsdtar -xvf "$srcs/UT_GOTY_CD2.iso"

    runHook postUnpack
  '';
}
```

After that the addition of these ISOs to `extraDependencies` would look something like:

```nix
{
  # Well +/- a way to extract the patches, if you prefer, keeping that around isn't
  # too bad either, that adds an extra layer of extra-download avoidance, because
  # the patches don't change much either and are just as required on each rebuild.
  system.extraDependencies = pkgs.ut1999.srcs;
}
```

This still keeps the ISO images on the system, it just changes the semantics to exactly what you are saying:

> This package needs three "sources": two ISO-files and the patch archive from OldUnreal.

Rather than what the package says right now, which goes something like:
> The package needs one "source", the patch archive from OldUnreal, nothing else. Also we randomly patch in two pre-extracted ISOs into a script, but those aren't part of the source, and you can't access them.

The only difference to the current patch is that the `unpackPhase` might take a bit more effort, and it takes some small changes to the `installPhase`. I haven't actually done that work, and it's kind of orthogonal to your patch - you didn't make the initial choice - hence feel free to dismiss this if it's too much effort. Or ask me to put my money where my mouth is and write the patch for you.
