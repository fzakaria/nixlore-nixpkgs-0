From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applyPatches: to extendMkDerivation, fix meta.position [v2]
Date: Fri, 13 Feb 2026 03:54:38 +0000
Message-ID: <489874.c3894714403@nixpkgs.nixlore.dev>
In-Reply-To: <489874@nixpkgs.nixlore.dev>
References: <489874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489874#issuecomment-3894714403
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pattern that people do with flakes and such is something like:

```nix
let
  orginalPkgs = import originalNixpkgs { inherit system; };
  
  newNixpkgs = originalPkgs.applyPatches {
    src = originalNixpkgs;
    postPatch = ''
      substituteInPlace "pkgs/by-name/so/somePkg/package.nix"
        --replace-fail "unhappy" "happy"
    '';
  };
  
  pkgs = import newNixpkgs { inherit system; };
in
pkgs.somePkg
# ...
```
Due to flakes (and other locking schemes) not supporting patching of dependencies.

In the last try, `fixupPhase` was not disabled. This lead to every shebang in nixpkgs attempting to be fixed, and probably other nonsense stuff.

In this try, I disabled all the phases I could except the ones that must be on: unpack, patch, install. This was previously enforced with `phases = ""`, though that is not really a pattern that is desired anymore, so I instead am disabling them. The only phases this method will leave intact are the ones that cannot be disabled currently in stdenv, namely:

- `prePhases`
- `preConfigurePhases`
- `preBuildPhases`
- `preInstallPhases`
- `preFixedupPhases`
- `preDistPhases`
- `postPhases`

These don't worry me because they are not very well known, nor used very much.
