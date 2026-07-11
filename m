From: "Izumemori" <Izumemori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sat, 11 Jul 2026 09:43:15 +0000
Message-ID: <538226.c4944483455@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-4944483455
X-GitHub-Login: Izumemori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, though I wonder if there's a better way that doesn't require this much boilerplate... Need to think.

A compose helper could be introduced into the steam package like this:

```nix
{  
  lib,
  steam-unwrapped,
  # ...
  steam, # Add a self-reference akin to how `discord` provides a self-reference to its passthrus
}: 
#...
passthru.withExtraConfig = extra: 
    steam.override (prev: { 
        extraProfile = (prev.extraProfile or "") + (extra.extraProfile or "");
        extraEnv = (prev.extraEnv or { }) // (extra.extraEnv or { });
        extraLibraries = pkgs: (prev.extraLibraries or (p: [ ])) pkgs
                            ++ (extra.extraLibraries or (p: [ ])) pkgs;
       # ...
    });
```

which would then be consumed by steamWithMillennium like this:
```nix
{ steam, millennium }:
(steam.withExtraConfig {
   extraLibraries = pkgs: [ millennium ];
   extraEnv.MILLENNIUM_RUNTIME_PATH = "...";
   extraProfile = '' ... '';
}).overrideAttrs { pname = "steam-with-millennium"; } # or however the variant should change its name, would need to be tested
```

Since the shape of the overrides (`extraEnv`, `extraLibraries`, etc) is a property of the `steam` package a compose helper in the steam package would make sense there.

This is also essentially the same composition `makeSteamRun` already does internally, the helper would just make this accessible from the outside.

One thing I've noticed is that makeSteamRun inherits the outer `extra*` args, so any variant would inherit a `passthru.run` that also carries the extra profile. I'm unsure if that might be a problem.

---

One other thing worth considering: By turning millennium into its own package and not a toggle, it becomes significantly harder to clean up the symlinks within the steam directory when reverting to the unmodified steam package. This _may_ lead to steam just breaking at some point even when people think they have the unmodified steam installed, but they still have an old version of the millennium bootstrap hook being injected. 

~~For this specific case it would probably be better to go through a bwrap bind-mount instead of a symlink. While that still leaves a mountpoint behind those files should be essentially a no-op whenever steam isn't explicitly started with millennium enabled.~~ Nvm, I tested it, a _dangling_ symlink isn't problematic while bwrap mountpoint stubs immediately cause steam to crash once not mounted to. But it's still worth thinking about the scenario of having an old version of millennium actively in /nix/store and it potentially breaking an unmodified steam.

The two options that come to mind are:
1. The base steam package includes a pruning step that removes all symlinks into the nix store, which would also guard against other mods that built upon this.
2. Document the existence of this caveat explicitly and point people to it when they are confused.
